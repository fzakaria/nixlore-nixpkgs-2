From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustscan: init at 1.8.0
Date: Sat, 29 Aug 2020 06:16:59 +0000
Message-ID: <96576.rc479614274@nixpkgs.nixlore.dev>
In-Reply-To: <96576.patch.50f728ece35a@nixpkgs.nixlore.dev>
References: <96576@nixpkgs.nixlore.dev> <96576.patch.50f728ece35a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96576#discussion_r479614274
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/rustscan/default.nix b/pkgs/tools/security/rustscan/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  fixupPhase = ''
> +    wrapProgram $out/bin/rustscan --prefix PATH ":" ${nmap}/bin ;
> +  '';
> +
> +  meta = with stdenv.lib; {

```suggestion
  meta = with lib; {
```

(See above.)
