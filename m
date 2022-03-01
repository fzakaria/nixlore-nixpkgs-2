From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astc-encoder: 3.3 -> 3.4
Date: Tue, 01 Mar 2022 08:38:19 +0000
Message-ID: <162133.c1055160294@nixpkgs.nixlore.dev>
In-Reply-To: <162133@nixpkgs.nixlore.dev>
References: <162133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162133#issuecomment-1055160294
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think the time is set to 1980-01-01 12:00:00 to make sure the build is reproducible. If you wish to fix the issue, please feel free to cherry-pick this pull request and open yours.

The fix should be something like

```nix
postPatch = ''
  substituteInPlace Source/cmake_core.cmake \
    --replace 'string(TIMESTAMP astcencoder_YEAR "%Y")' 'set(astcencoder_YEAR "2022")'
'';
```
