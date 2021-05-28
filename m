From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce Arcan
Date: Fri, 28 May 2021 13:14:10 +0000
Message-ID: <123287.rc641539080@nixpkgs.nixlore.dev>
In-Reply-To: <123287.patch.97f534609018@nixpkgs.nixlore.dev>
References: <123287@nixpkgs.nixlore.dev> <123287.patch.97f534609018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123287#discussion_r641539080
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/pipeworld/default.nix b/pkgs/applications/window-managers/pipeworld/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    Name=${pname}
> +    Exec=$out/bin/${pname}
> +    Type=Application" > $out/share/applications/${pname}.desktop
> +    chmod +x $out/share/applications/${pname}.desktop
> +  '';
> +
> +  meta = {
> +    lib.description = "";

Instead of using the suggestion of Github, I need to explain a thing or ten.

Everything about the meta attribute of a Nix package can be found on the official documentation:
https://nixos.org/manual/nixpkgs/stable/#chap-meta
(The example code is a bit old; we use `lib` instead of `stdenv.lib` nowadays.)
For our purposes here, read that chapter just before `7.1. Standard meta-attributes`.

On the other hand, I have noticed you misunderstood it completely the `lib.` question here.

First, forget the [anti-patterns](https://nix.dev/anti-patterns/) tutorial. Most of it is not useful here.

Second, the `with lib;` construction inserts the `lib;` into the scope it is called. Think on it as the `using namespace std; ` of C++.

Third: think on `meta` attribute as a C `struct` with this declaration:

```C
struct meta {
   string homepage;
   string description;
   string longDescription;
   listOfLicenses license;
   maintainersList maintainers;
   platformList platforms;
  // and a plethora of other things
};
```
When you use 

```
meta = { lib.homepage
```

You are basically saying `meta` has the following C declaration:

```C
struct meta {
   struct lib {
      string homepage;
      string description;
   //...
   };
};
```

And, well, this is not the same thing as above.

If you read the link I supplied above, you understood that meta attributes does not change the ending result of a package. Therefore, your error will not be noticed locally.

But the Ofborg bot we are using here makes some checks to the code you provide to him. It will point this failures in the meta attributes you did above.

Therefore, fix this mess in order to make the bot happy :)
