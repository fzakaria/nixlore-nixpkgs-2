From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 06:16:00 +0000
Message-ID: <96576.rc479614215@nixpkgs.nixlore.dev>
In-Reply-To: <96576.patch.50f728ece35a@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev> <96576.patch.50f728ece35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#discussion_r479614215
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rustscan/default.nix b/pkgs/tools/security/rustscan/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  cargoSha256 = "0mj214f2md7kjknmcayc5dcfmlk2b8mqkn7kxzdis8qv9a5xcbk8";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  fixupPhase = ''
> +    wrapProgram $out/bin/rustscan --prefix PATH ":" ${nmap}/bin ;
> +  '';

From an admittedly very quick look, it seems that `nmap` is only hardcoded in the source once. You could patch this up and then you do not need a wrapper (which is always nice):

```
  postPatch = ''
    substituteInPlace src/main.rs \
      --replace 'Command::new("nmap")' 'Command::new("$out/bin/nmap")'
  '';
```

Untested, but just to give an idea of how you could do this.
