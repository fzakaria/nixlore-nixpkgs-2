From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Don't `createHome` for the `hydra` user
Date: Sun, 24 Jan 2021 23:27:47 +0000
Message-ID: <110722.rc563402023@nixpkgs.nixlore.dev>
In-Reply-To: <110722.patch.6f298e14a591@nixpkgs.nixlore.dev>
References: <110722@nixpkgs.nixlore.dev> <110722.patch.6f298e14a591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110722#discussion_r563402023
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/hydra/default.nix b/nixos/modules/services/continuous-integration/hydra/default.nix
> @@ -231,7 +231,6 @@ in
>      users.users.hydra =
>        { description = "Hydra";
>          group = "hydra";
> -        createHome = true;
>          home = baseDir;

I'd add a comment (probably want to apply this locally and reflow) so this doesn't come back:

```suggestion
        # We don't enable `createHome` here because the creation of the home directory is handled by the hydra-init service below.
        home = baseDir;
```

Maybe even that comment (slightly reworded) + an explicit `createHome = false`? Probably unnecessary though.
