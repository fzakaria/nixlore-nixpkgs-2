From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pianotrans: Use torch-bin on darwin
Date: Mon, 06 Mar 2023 21:32:44 +0000
Message-ID: <219104.c1457033573@nixpkgs.nixlore.dev>
In-Reply-To: <219104@nixpkgs.nixlore.dev>
References: <219104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219104#issuecomment-1457033573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Quite a bit less significant on my i7-1255U.

```
❯ nix-shell -p pianotrans --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/n6h3r96m44qks0a3p265h5jh7vjq6l4z-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 14.178 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
```

```
❯ nix-shell -p '(pianotrans.override { python3 = python3.override { packageOverrides = self: super: { torch = super.torch-bin; }; }; })'  --command "pianotrans cut_liszt.opus"
Queue: cut_liszt.opus
--------------------------------------------------------------------------------
Checkpoint path: /nix/store/id2dy9vy90ydrnkgass468ipkf9i46cd-python3.10-piano-transcription-inference-0.0.5/share/checkpoint.pth
Using cpu for inference.
Using CPU.
--------------------------------------------------------------------------------
Transcribe: cut_liszt.opus
Segment 0 / 3
Segment 1 / 3
Segment 2 / 3
Segment 3 / 3
Write out to cut_liszt.opus.mid
Transcribe time: 14.027 s
--------------------------------------------------------------------------------
Queue finished.
--------------------------------------------------------------------------------
