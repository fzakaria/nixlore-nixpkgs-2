From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sun, 01 Nov 2020 01:03:19 +0000
Message-ID: <102265.rc515560086@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515553799@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515553799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515560086
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    rev = "363a3f0033fcca2d45b0d1f0fc74d6470c9db10d";
> +    fetchSubmodules = true;
> +    sha256 = "03alrfy7axq64k9lrs14afc0m6zn5gr5glhgx9i2r1yam7wdmz5c";
> +  };
> +
> +  buildInputs = [
> +    poco
> +    pkgconfig

I did this:

```
  nativeBuildInputs = [
    poco
    pkg-config
  ];
```

But it says

```
bburdette@BB-5520:~/op-code/nixpkgs$ nix-env -f . -iA timekeeper
error: undefined variable 'pkg-config' at /home/bburdette/op-code/nixpkgs/pkgs/applications/office/timekeeper/default.nix:23:5
```
