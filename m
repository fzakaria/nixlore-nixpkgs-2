From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/forgejo: fork from nixos/gitea (split)
Date: Sat, 30 Sep 2023 18:30:13 +0000
Message-ID: <248310.c1741831682@nixpkgs.nixlore.dev>
In-Reply-To: <248310@nixpkgs.nixlore.dev>
References: <248310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248310#issuecomment-1741831682
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@schmittlauch This is not a breaking change, since it does not break anything that would have worked otherwise.
cc @SuperSandro2000 Maybe this explaination can also address some of your concerns about making `migrating from gitea to forgejo unnecessarily hard for no technical reason`

I have typed out migration instructions above. My intention is to verify these on another machine, and then prepare release notes alongside a runtime warning for when `services.gitea.package` is overridden with forgejo.

I understand your concerns about smoothing out the migration path (and, in fact, share some of them), but I feel like we need to separate out the arguments a bit:
- right now, we expect the approach of dropping in the forgejo package to the gitea module, to keep working (mostly; as well as it did so far) for the time being (despite forgejo having stopped describing itself as a drop-in)
- if it stops working, you'd probably find yourself in a conversation with the nixos gitea maintainers, who probably would point you to this module
- the only sense in which this could conceivably be a breaking change is in the social sense, where gitea maintainers will probably be slightly less interested in dealing with your forgejo problems
- hence, I don't share the sense of urgency, that your post seems to be conveying

All that said: I share your interest in getting in proper release notes and documenting the migration path, and if you have a good idea on where to put that migration script, I'd be grateful.

I don't share your concerns about needing manual intervention: You can, in fact, configure the forgejo module such that it would use the gitea user/database/folder, in order to migrate without requiring manual intervention at all. Thinking about it, that would probably be good to document that as another possible migration path.

In fact, despite having brought up this point myself before, I'm now more in favor of giving forgejo its separate infrastructure:
- this lessens the chance of accidentally stepping on gitea's toes or vice versa
- makes it easier to run gitea and forgejo side-by-side, when you're trying to decide which one to use
- makes it less confusing when trying to look into the folders/database
- so new-user experience would be a lot better, and IMO this trumps the need for existing users to look at docs when trying to do a voluntary migration

I'll try to get the forgejo module with all the docs sewn-up in time for this release, help is welcome.
