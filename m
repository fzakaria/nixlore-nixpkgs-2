From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2022-05 -> 2022-09
Date: Thu, 07 Jul 2022 08:13:11 +0000
Message-ID: <179396.c1177233288@nixpkgs.nixlore.dev>
In-Reply-To: <179396@nixpkgs.nixlore.dev>
References: <179396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179396#issuecomment-1177233288
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm out of my depth again. Can't figure anything out even with any derivation of:
```nix
{
  name = "bcachefs-${commit}";

  patch = fetchpatch {
    name = "bcachefs-${commit}.diff";
    url = "https://evilpiepirate.org/git/bcachefs.git/rawdiff/?id=${commit}&id2=v${lib.versions.majorMinor kernel.version}";
    sha256 = diffHash;

    postFetch = ''
      ${pkgs.buildPackages.patchutils}/bin/filterdiff -x 'a/block/bio.c' "$out" > "$tmpfile"
      mv "$tmpfile" "$out"
    '';
};
```
