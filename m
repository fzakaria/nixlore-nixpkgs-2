From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Tracking] ROCm packages
Date: Mon, 06 Feb 2023 17:01:10 +0000
Message-ID: <197885.c1419415888@nixpkgs.nixlore.dev>
In-Reply-To: <197885@nixpkgs.nixlore.dev>
References: <197885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197885#issuecomment-1419415888
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Madouura thanks a lot for your work on this!
I was looking at testing rocm support for torch with openai-whisper.
I've added the following package
```
          (openai-whisper.overrideAttrs (finalAttrs: previousAttrs: {
            torch = python3Packages.torchWithRocm;
          }))
```

however when I try to run it ` whisper cougar_town.mp3 --model large-v2 --device 'cuda'`
then I get
```
RuntimeError: Attempting to deserialize object on a CUDA device but torch.cuda.is_available() is False. If you are running on a CPU-only machine, please use torch.load with map_location=torch.device('cpu') to map your storages to the CPU.
```

when I type rocminfo, It does show me a gpu though.
If there is anything that can be tried, I'd be happy to test stuff.

(using cuda as device is coming from the guide [here](https://pytorch.org/docs/stable/notes/hip.html)
