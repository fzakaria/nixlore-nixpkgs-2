From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/postgresql: fix several issues
Date: Wed, 05 Aug 2020 18:20:10 +0000
Message-ID: <94454.rc465916681@nixpkgs.nixlore.dev>
In-Reply-To: <94454.rc465871799@nixpkgs.nixlore.dev>
References: <94454@nixpkgs.nixlore.dev> <94454.rc465871799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94454#discussion_r465916681
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgresql-wal-receiver.nix b/nixos/tests/postgresql-wal-receiver.nix
> @@ -28,6 +28,9 @@ let
>      meta.maintainers = with maintainers; [ pacien ];
>  
>      machine = { ... }: {
> +      systemd.tmpfiles.rules = [

```suggestion
      # Needed because this test uses a non-default 'services.postgresql.dataDir'.
      systemd.tmpfiles.rules = [
```
