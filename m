From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] doc: add systemd chapter
Date: Fri, 17 Dec 2021 08:55:32 +0000
Message-ID: <142282.rc771210456@nixpkgs.nixlore.dev>
In-Reply-To: <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
References: <142282@nixpkgs.nixlore.dev> <142282.patch.7e0abb67d512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142282#discussion_r771210456
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/systemd-handling-dependencies.section.md b/nixos/doc/manual/development/systemd-handling-dependencies.section.md
> @@ -0,0 +1,26 @@
> [...]
> +- use `requires = [ "B" ];`, if service A will not start without B. Systemd will try to start B and will not start A in case B fails.
> +- use `bindsTo = [ "B" ];`, if service A should be shutdown in case of a failure of B.
> +
> +After:
> +- use `after = [ "B" ];`, if service A needs B to active before it is started. Note that with this setting, if you shutdown B, A will be shut down first.
> +
> +PartOf:
> +- use `partOf = [ "B" ];`, if service A needs to re-started when service B is.

```suggestion
- use `partOf = [ "B" ];`, if service A needs to be re-started when service B restarts.
```
