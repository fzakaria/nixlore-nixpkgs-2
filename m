From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ctranslate2: add withOneDNN, withOpenblas, withRuy
Date: Wed, 14 Jun 2023 22:23:45 +0000
Message-ID: <237788.c1592070847@nixpkgs.nixlore.dev>
In-Reply-To: <237788@nixpkgs.nixlore.dev>
References: <237788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237788#issuecomment-1592070847
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems to break wyoming-faster-whisper. Maybe we need `withOneDNN` now as well.
```pytb
ERROR:asyncio:Task exception was never retrieved
future: <Task finished name='Task-8' coro=<AsyncEventHandler.run() done, defined at /nix/store/w2zfwrs2b7yam7v33w35dw5nq69qj1rw-python3.10-wyoming-0.0.1/lib/python3.10/site-packages/wyoming/server.py:26> exception=RuntimeError('could not create a primitive')>
Traceback (most recent call last):
  File "/nix/store/w2zfwrs2b7yam7v33w35dw5nq69qj1rw-python3.10-wyoming-0.0.1/lib/python3.10/site-packages/wyoming/server.py", line 32, in run
    if not (await self.handle_event(event)):
  File "/nix/store/rhnfi362r2rib18mhh8czmwryzn2b611-wyoming-faster-whisper-0.0.3/lib/python3.10/site-packages/wyoming_faster_whisper/handler.py", line 67, in handle_event
    text = " ".join(segment.text for segment in segments)
  File "/nix/store/rhnfi362r2rib18mhh8czmwryzn2b611-wyoming-faster-whisper-0.0.3/lib/python3.10/site-packages/wyoming_faster_whisper/handler.py", line 67, in <genexpr>
    text = " ".join(segment.text for segment in segments)
  File "/nix/store/rhnfi362r2rib18mhh8czmwryzn2b611-wyoming-faster-whisper-0.0.3/lib/python3.10/site-packages/wyoming_faster_whisper/faster_whisper/transcribe.py", line 162, in generate_segments

    for start, end, tokens in tokenized_segments:
  File "/nix/store/rhnfi362r2rib18mhh8czmwryzn2b611-wyoming-faster-whisper-0.0.3/lib/python3.10/site-packages/wyoming_faster_whisper/faster_whisper/transcribe.py", line 186, in generate_tokenized_segments
    result, temperature = self.generate_with_fallback(segment, prompt, options)
  File "/nix/store/rhnfi362r2rib18mhh8czmwryzn2b611-wyoming-faster-whisper-0.0.3/lib/python3.10/site-packages/wyoming_faster_whisper/faster_whisper/transcribe.py", line 279, in generate_with_fallback
    result = self.model.generate(
RuntimeError: could not create a primitive
