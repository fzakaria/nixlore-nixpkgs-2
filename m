From: "algorithmiker" <algorithmiker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mkFlutterApp does not respect preBuild and preInstall
Date: Sun, 01 Jan 2023 16:26:43 +0000
Message-ID: <208634.c1368481305@nixpkgs.nixlore.dev>
In-Reply-To: <208634@nixpkgs.nixlore.dev>
References: <208634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208634#issuecomment-1368481305
X-GitHub-Login: algorithmiker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks. Will try. I didn't realize it created two derivations.

EDIT: what should I set sourceRoot to? if I set it like this:
```nix
# packagesrc is defined earlier
mkFlutterApp {
  src = packagesrc;
  sourceRoot = "${packagesrc}/packages/gui_app";
}
````

it'll complain for each file of `packages/gui_app` that 
```
chmod: changing permissions of '/nix/store/7ww5hfaipjm2y10ad2pzqcfvllcizmwv-source/packages/gui_app/[file]: Operation not  permitted
```
