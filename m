From: "iclanzan" <iclanzan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Roc Toolkit
Date: Thu, 23 Sep 2021 01:28:32 +0000
Message-ID: <129567.c925445121@nixpkgs.nixlore.dev>
In-Reply-To: <129567@nixpkgs.nixlore.dev>
References: <129567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129567#issuecomment-925445121
X-GitHub-Login: iclanzan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to package `roc-toolkit` in https://github.com/NixOS/nixpkgs/pull/139054 but am not yet successful at using it with pipewire’s module. After adding the build input, adjusting the flag and recompiling pipewire I can confirm the presence of the `libpipewire-module-roc-*` modules but I am getting the following error when configuring the [sink](https://docs.pipewire.org/page_module_roc_sink.html) and [source](https://docs.pipewire.org/page_module_roc_source.html) as per the docs:
```
core 0x559f843cba70: can't find protocol 'PipeWire:Protocol:Native': Operation not supported
pipewire[2554]: can't connect: Operation not supported
```

Using roc-toolkit’s builtin pulseaudio support works great through pipewire however, and performs much better (lower latency and more stable sound) than the pulseaudio tunnel module.
