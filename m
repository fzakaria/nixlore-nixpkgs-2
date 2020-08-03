From: "Church-" <Church-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jellyfin 10.5.5 -> 10.6.0
Date: Mon, 03 Aug 2020 14:23:02 +0000
Message-ID: <93654.c668051292@nixpkgs.nixlore.dev>
In-Reply-To: <93654@nixpkgs.nixlore.dev>
References: <93654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93654#issuecomment-668051292
X-GitHub-Login: Church-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ultimately, I think it should be up for the user / sysadmin to decide how and if they want to backup the jellyfin state directory. One solution that could be nice is to do it the PostgreSQL way, and use the `system.stateVersion` option to check if we want to upgrade to 10.6+, by adding the `package` option, and doing something like this:
> 
> ```nix
> {
>   services.jellyfin.package = mkDefault (
>     if versionAtLeast config.system.stateVersion "20.09" then pkgs.jellyfin
>     else pkgs.jellyfin_10_5);
> }
> ```
> 
> That would mean we would also have to add the `jellyfin_10_5` pkg, and print a friendly warning to the user if the `stateVersion` is less than `20.09`.
> 
> Sorry to ask you that again, but could you also update the version to the recently released 10.6.2?

Given we want to waylay any possible db corruptions/rollback issues.

Maybe defaulting to pkgs.jellyfin10_5 and having to opt in to pkgs.jellyfin without the dep rectifying above.
Thoughts @minijackson? Otherwise I'm all for your approach.
