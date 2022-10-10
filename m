From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mathematica: repeatedly having to add `Mathematica_13.1.0_BNDL_LINUX.sh` to nix store is annoying
Date: Mon, 10 Oct 2022 19:02:57 +0000
Message-ID: <192886.c1273702756@nixpkgs.nixlore.dev>
In-Reply-To: <192886@nixpkgs.nixlore.dev>
References: <192886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192886#issuecomment-1273702756
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But why would it not garbage collect the file anymore? 

For the same reason it won't remove `./my-script` from `/nix/store` if you do:

```nix
let
  my-script-wrapper = pkgs.writeShellScriptBin "my-script-wrapper" ''
    ${./my-script} --something 
  '';
  
in
{
  environment.systemPackages = [ my-script-wrapper ];
}
```

That is to say: if some file is referenced inside the Nix expression used to build your system, Nix will know about it and keep track of it (using mechanisms such as [string contexts](https://shealevy.com/blog/2018/08/05/understanding-nixs-string-context/)).

Otherwise e.g. installing a game and doing `nix-collect-garbage` would remove all of that game's assets from `/nix/store`, which is not what anybody wants 🙂 

(so, to reiterate: there is nothing special about putting that file in `environment.variables` - if you replaced `${./my-script}` with `${./mathematica-installer}` in the script above, it would also work (even if you never actually called `my-script-wrapper`) - as long as the file is referenced _somewhere_, AFAIR.)
