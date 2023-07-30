From: "Minion3665" <Minion3665@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] privatebin: init at 1.5.2; nixos/privatebin: init, nixosTests.privatebin: init, pbincli: init at 0.3.5
Date: Sun, 30 Jul 2023 22:35:49 +0000
Message-ID: <234287.rc1278628827@nixpkgs.nixlore.dev>
In-Reply-To: <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
References: <234287@nixpkgs.nixlore.dev> <234287.patch.39510fd3ef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234287#discussion_r1278628827
X-GitHub-Login: Minion3665
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/privatebin.nix b/nixos/modules/services/web-apps/privatebin.nix
> @@ -0,0 +1,274 @@
> [...]
> +          };
> +        }
> +      '';
> +      description = lib.mdDoc ''
> +        Privatebin configuration as outlined in
> +        <https://github.com/PrivateBin/PrivateBin/wiki/Configuration>.
> +
> +        Available sections are `[main]`, `[expire]`, `[expire_options]`,

Some of these sections (e.g. expire_options) depend on ordering of the keys. As this is currently just an attribute set (and therefore not ordered) to get a list like this
![image](https://github.com/NixOS/nixpkgs/assets/34243578/6b1ca240-ed7a-441b-8525-1c66628f644a)
one has to make their attribute set look like this
![image](https://github.com/NixOS/nixpkgs/assets/34243578/faaf608a-1526-4d2a-b538-7e1c22995561)

(as PrivateBin labels for expire options parse this name you can't name them something else that sorts correctly alphabetically)

Perhaps we should consider changing this so we may take a list to keep order - although this may be challenging given the nature of the default ini convertor (I'm not sure)
