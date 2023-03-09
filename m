From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.torch: Fix performance problem on darwin
Date: Thu, 09 Mar 2023 11:50:52 +0000
Message-ID: <220017.c1461889823@nixpkgs.nixlore.dev>
In-Reply-To: <220017@nixpkgs.nixlore.dev>
References: <220017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220017#issuecomment-1461889823
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've made a github action to test x86_64-darwin, https://github.com/azuwis/pianotrans/actions/runs/4373108055/jobs/7650862384

The result:

Torch-bin:
```
Transcribe time: 30.519 s
Transcribe time: 30.065 s
Transcribe time: 29.004 s
Transcribe time: 28.713 s
Transcribe time: 28.911 s
Transcribe time: 45.366 s
Transcribe time: 101.648 s
Transcribe time: 70.682 s
Transcribe time: 70.235 s
Transcribe time: 26.910 s
```

Enable mklDnn, disable Accelerate.framework (current nixpkgs):
```
Transcribe time: 64.889 s
Transcribe time: 59.743 s
Transcribe time: 61.396 s
Transcribe time: 59.938 s
Transcribe time: 60.521 s
Transcribe time: 60.098 s
Transcribe time: 59.536 s
Transcribe time: 63.212 s
Transcribe time: 61.648 s
Transcribe time: 63.184 s
```

Disable mklDnn, enable Accelerate.framework:
```
Transcribe time: 54.248 s
Transcribe time: 52.206 s
Transcribe time: 51.521 s
Transcribe time: 54.340 s
Transcribe time: 54.419 s
Transcribe time: 50.019 s
Transcribe time: 50.763 s
Transcribe time: 47.536 s
Transcribe time: 47.214 s
Transcribe time: 48.254 s
```

Enable mklDnn, enable Accelerate.framework:
```
Transcribe time: 46.777 s
Transcribe time: 46.982 s
Transcribe time: 46.966 s
Transcribe time: 46.838 s
Transcribe time: 45.889 s
Transcribe time: 46.136 s
Transcribe time: 47.243 s
Transcribe time: 46.703 s
Transcribe time: 47.070 s
Transcribe time: 46.289 s
```

We should enable mklDnn and enalbe Accelerate.framework for x86_64-darwin, but still the performance of torch is not as good as torch-bin.
