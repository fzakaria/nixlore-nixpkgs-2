From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFC: `ensure`-style options in NixOS modules
Date: Mon, 13 Nov 2023 20:19:38 +0000
Message-ID: <206467.c1809004246@nixpkgs.nixlore.dev>
In-Reply-To: <206467@nixpkgs.nixlore.dev>
References: <206467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206467#issuecomment-1809004246
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> In my experience at work, state management is hard. That Nix has a hard time dealing with it does not mean in the slightest that Nix is not good. With that out of the way, here are a few interesting state migration examples and principles I read about and rediscovered at work:

Thank you for your lengthy feedback, I mostly agree with you (except in some points where I don't see a compelling case where I can agree).

> * To automatically migrate (and downgrade) a database, you need an up (and down) script that transitions the database to the new (or to the old) script. Taking Gitea example above, it seems they don’t provide a down script. If they don’t, there’s nothing we at Nix can do there. Also, applying a script can take a while and render your system useless while the migration happens, if not done correctly.

Yep, it's a classical problem and why we should probably invest in standardizing `automaticMigrations` knobs for each NixOS module which enable manual migrations, of course, some of them doesn't, which let us move to the next point you wrote.

> * You can backup before each migration. This could help with the down script missing. But it’s sometimes not doable. Restoring the db could be a very costly operation that requires a lot of downtime. It shouldn’t, but if you’re talking about Tbs of data, then everything takes time. Also you lose any changes done by users when you restore backups.

That is true, but this is a self-inflicted limitation. You don't need to pay the backup cost (though you should always pay it for disaster recovery recipes anyway, right?), you can simply reuse your filesystem or rely on application-specific backup/snapshots technologies.

It's not always clear to a user, but there's a treasure trove of technologies we are usually sitting and not using, massaging filesystem snapshots to make use of them in this context is a trivial example of that. (and yes you can make the database cooperate with flushing the pages, etc. It requires **work**, it's not hard.)

The delta lost is unfortunate but also inevitable, what would you even expose your application to your users if you didn't finish validating the deployment? And if you do so because there is a weird bug in the application, we are in the set of cases where it will be almost impossible to automate any meaningful answer to this problem and requires manual work every time, so I would say that losing a delta of your state by roll backing a half-broken application is out of scope.

We can tolerate broken applications, but it is very complicated if not impossible to tolerate **half broken** applications. Failure mode is part of engineering, and failing hard is important. Failure to do so, well… will create disasters.

Disaster require disaster recovery plans and no automation can save us of that, we can just make it easier at most.

> * We rarely update software and database state at the same time. Let’s take a concrete example which updates a database column type. We usually do it like so:
>   
>   1. Add a new column with the new type with NULL data in it.
>   2. Update software to use new column and fallback to previous column if the value is NULL.
>   3. Run a background script copying data from the old column to the new one, transforming the data as required.
>   4. Make sure everything runs fine with the new column with a canary, smoke tests, etc.
>   5. Update code to only use new column.
>   6. Drop column from table.
>      Each step should be tested extensively too. Each step becomes more complicated if you have multiple nodes in your cluster, sharding, AZ replication, a lot of data.
> 
> I’m sure I’m forgetting a lot here as I’m writing from memory. But I want to convey that IME database updates are rarely free and snappy and easy. Im not sure how all these steps can happen in one deploy command. Nor how Nix can solve this problem space.

I respectfully disagree on "rarely free, snappy and easy", in my experience, they are almost always free, snappy and easy, they rarely fail!

The problem is that when they fail, it's rarely actionable because people are not used to it failing. People are not aware of everything that can go wrong. That's understandable, it mostly goes right.

Solving a problem space makes little sense to me. The Nix expression language trivially decreases (as demonstrated by now) the difficulty to intertwine complex application dependencies at the meta-level in a reusable fashion, via the NixOS module system (so called an expert system sometimes).

The Nix expression language can also trivially decrease the difficulty to tame the state convergence situation by providing abstractions to describe state convergence at the NixOS module level and let it be an emergent (complex) system.

Of course, this is not for the faint of the hearts and will probably never be useful for A/Z replication sharding blablabla use cases for now, as we don't even have "remote systemd" (which is key to enable Kubernetes-style use cases natively with Nix), but I bet this can tremendously help for the rare cases where it fails, because those cases are usually simple and easy.

Even backupping automatically before performing a state transition would be largely welcome by many of us because we have the backup storage, and we just don't have the opportunity to enable such measures.

> The main issue IMO is Nix automatically produces a diff of old state to new state which works great to deploy new stateless binaries. But to deploy stateful stuff, we should be able to let the user override the internal automatic diffing and describe how the migration should happen, in multiple discrete steps.

Nix is able to diff closures (of .drvs or realized store paths). Not state. It is us who decide to give meaning to a diff of closures.

For what is worth, we can totally introduce more steps to the switch-to-configuration.pl logic to let them override the automatic diffing and perform policy based deployments, I will mention this again https://github.com/NixOS/nixops/pull/1245.

There is a tension between NixOS being a normal operating system and NixOS embracing completely operation-style logic and offer them by default with empty policy, which makes it trivial for people like us to use them for implementing our own policies on the top of that.

More advanced convergence engines could be built on the top of the existing things, there's no reason to use the NixOS default provided one, there's no reason to have a unique implementation. What we need to do though is to be able to capture the expressivity we need to understand what does it mean to perform state convergence and express database migrations or anything as simply an act of state convergence.

> Also, it doesn’t help that when you update to a new nixpkgs commit, you update everything at once. It would be nice to be able to update to a new nixpkgs commit but be able to apply changes with other strategies than « all at once », like one binary at a time.

I don't think "one binary at a time" will ever make sense for NixOS, partial updates are physically impossible for a good reason. What you are looking for though is a way to keep old systemd units running with their old paths and swap them with their new version, one at a time.

But you need to bring your own rollback policy in case of failures to roll out.

> Another tangential comment, which is in no way a criticism, is we should invest more in our observability tooling. Most of the big open source projects I host do not provide a good story there. We should embrace extensive tracing and metrics on top structured logging. This would help tremendously IMO.

I am not sure that I understand how is it related to the matter, though. This is the problem of the software you are running and should be tracked somewhere else (even in the issue tracker of the software you are using!).

OTEL and whatnot are things that are available in nixpkgs in the reasonable limits, we are not really the place to hold upstreams accountable on this. :)
