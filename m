From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datalad installation fails with error: boto-2.49.0 not supported for interpreter python3.10
Date: Wed, 07 Sep 2022 21:55:01 +0000
Message-ID: <189914.c1239944699@nixpkgs.nixlore.dev>
In-Reply-To: <189914@nixpkgs.nixlore.dev>
References: <189914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189914#issuecomment-1239944699
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A couple of tests, including the latest datalad version 0.17.5:

- datalad 0.16.5 and 0.17.5 build with nixos-22.05 (python 3.9.13)
- datalad 0.16.5 builds with unstable and python39
- datalad 0.17.5 fails to build with unstable and python310: ERROR: Could not find a version that satisfies the requirement chardet<5.0.0,>=3.0.4 (from datalad)

after replacing boto with boto3 (current version):
- datalad  0.16.5 and 0.17.5 fail to build with nixos-22.05 (python39 and python310): ERROR: Could not find a version that satisfies the requirement boto (from datalad)
- datalad  0.16.5 fails to build with unstable (python39 and python310): ERROR: Could not find a version that satisfies the requirement boto (from datalad)
- datalad 0.17.5 fails to build with unstable (python39 and python310): ERROR: Could not find a version that satisfies the requirement chardet<5.0.0,>=3.0.4 (from datalad)

chardet is at 4.0 in nixos-22.05 and 5.0 in unstable
