From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pianotrans: init at 1.0
Date: Wed, 07 Sep 2022 06:36:07 +0000
Message-ID: <163568.c1238968064@nixpkgs.nixlore.dev>
In-Reply-To: <163568@nixpkgs.nixlore.dev>
References: <163568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163568#issuecomment-1238968064
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't reproduce the problem here, how did you run the program?

```
$ git clone --depth 1 --branch pianotrans https://github.com/azuwis/nixpkgs.git
$ cd nixpkgs
$ nix run .#pianotrans -- /tmp/cut_liszt.opus 
Queue: /tmp/cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/nq6qbw90lsqkfgvz5cmac4vd51747d36-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: /tmp/cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to /tmp/cut_liszt.opus.mid
Transcribe time: 47.356 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
$ nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.11 (Raccoon), 22.11.20220730.7b9be38`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```
