From: "bburdette" <bburdette@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Timekeeper gtk app
Date: Sun, 01 Nov 2020 01:03:23 +0000
Message-ID: <102265.rc515560091@nixpkgs.nixlore.dev>
In-Reply-To: <102265.rc515553811@nixpkgs.nixlore.dev>
References: <102265@nixpkgs.nixlore.dev> <102265.rc515553811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102265#discussion_r515560091
X-GitHub-Login: bburdette
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/timekeeper/default.nix b/pkgs/applications/office/timekeeper/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    sha256 = "03alrfy7axq64k9lrs14afc0m6zn5gr5glhgx9i2r1yam7wdmz5c";
> +  };
> +
> +  buildInputs = [
> +    poco
> +    pkgconfig
> +  ] ++ (with gnome2; [
> +    gtkmm

Ok I tried this:

```
  buildInputs = [ gtkmm2 ] ++ (with gnome2; [
    libglademm
    libglade
  ]);
```

But I get:

```
bburdette@BB-5520:~/op-code/nixpkgs$ nix-env -f . -iA timekeeper
error: undefined variable 'gtkmm2' at /home/bburdette/op-code/nixpkgs/pkgs/applications/office/timekeeper/default.nix:26:19
```
