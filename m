From: "francishamel" <francishamel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fwup is out-of-date
Date: Thu, 28 Jan 2021 04:19:50 +0000
Message-ID: <110991.c768788926@nixpkgs.nixlore.dev>
In-Reply-To: <110991@nixpkgs.nixlore.dev>
References: <110991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110991#issuecomment-768788926
X-GitHub-Login: francishamel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to use this overlay for now:

```
self: super:
{
  fwup = super.fwup.overrideAttrs (old: {
    src = super.fetchFromGitHub {
      owner = "fhunleth";
      repo = "fwup";
      rev = "v1.8.3";
      sha256 = "0p3kp1kai5zrgagjzhd41gl84gfqk04qnq1d1dnf0ckvhsfdq9vb";
    };
    
    buildInputs = with super; [
      libarchive
      libconfuse
      which
      xdelta
    ];
  });
}
```
