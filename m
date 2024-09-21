From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: replace initialDatabases, ensureDatabases, and ensureUsers options with activationScripts option
Date: Sat, 21 Sep 2024 10:53:44 +0000
Message-ID: <107342.c2365142721@nixpkgs.nixlore.dev>
In-Reply-To: <107342@nixpkgs.nixlore.dev>
References: <107342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107342#issuecomment-2365142721
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> database operation libraries in different programming languages provide similar ensure* operations

Not sure which tools you're talking about specifically, but let's not forget that we follow a declarative paradigm and changing options with nothing happening afterwards will be pretty unintuitive.

Like, it was already a surprise to people when the very first nextcloud module had configuration parameters that couldn't be changed after first install and this module has way less users than the postgresql module.

> and it won't be a problem as long as we don't consider extending the ensureDatabases option to be a difficult task.

I'm afraid I don't understand what you want to say here.

Yes, I do think it's a non-trivial task. Yes, it caused pain for the maintainers during the past two releases.

> If not, we can throw an error and refuse to start, prompting the user to manually adjust the relevant options. 

I think it's way too harsh to break the entire DB server if a single database is having problems.

> But in fact, I think it's just an implementation issue, and it has nothing to do with how the options are designed.

What's the improvement if the semantics of the options is the exact same, the code is just executed at a different time?

---

The core issue we have is that users and databases are not configuration, but data in case of database software. So our current tooling is limited here, unfortunately.

There are ideas laid out https://github.com/NixOS/nixpkgs/issues/206467. My preference is to have useful tooling for state-management in NixOS in general. Not some ad-hoc solution hacked down in the prestart hook that has the potential of confusing users and being a pain to maintainers.

While I have rough plans for it, I don't know if I get to that soonish. If anybody is faster, feel free!
