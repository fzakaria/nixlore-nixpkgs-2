From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore: 3.6.2 -> 4.0.1
Date: Thu, 05 Jan 2023 09:31:18 +0000
Message-ID: <206559.c1371978687@nixpkgs.nixlore.dev>
In-Reply-To: <206559@nixpkgs.nixlore.dev>
References: <206559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206559#issuecomment-1371978687
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've tried this. While the editing works fine, I can't seem to play any sound. From logs, the related lines seem to be:
> 
> ```
> ALSA lib dlmisc.c:337:(snd_dlobj_cache_get0) Cannot open shared library libasound_module_pcm_pipewire.so (/nix/store/w48s09nmw20zq61snxin75phnz902wp6-alsa-lib-1.2.7.2/lib/alsa-lib/libasound_module_pcm_pipewire.so: cannot open shared object file: No such file or directory)
> 20:12:04.079 | ERROR | main_thread | AudioModule | setupAudioDriver: audio output open failed
> 20:12:04.080 | ERROR | main_thread | MuseSamplerLibHandler | MuseSamplerLibHandler: Unable to open MuseSampler library, path: libMuseSamplerCoreLib.so
> 20:12:04.080 | ERROR | main_thread | MuseSamplerResolver | checkLibrary: Incompatible MuseSampler library; ignoring
> ...
> mscore: pcm.c:1347: snd_pcm_drain: Assertion `pcm' failed.
> ```
> 
> On close it crashes:
> 
> ```
>                 Stack trace of thread 373416:
>                 #0  0x00007efd7348abc7 __pthread_kill_implementation (libc.so.6 + 0x8abc7)
>                 #1  0x00007efd7343db46 raise (libc.so.6 + 0x3db46)
>                 #2  0x00007efd734284b5 abort (libc.so.6 + 0x284b5)
>                 #3  0x00007efd734283d9 __assert_fail_base.cold.0 (libc.so.6 + 0x283d9)
>                 #4  0x00007efd734367b6 __assert_fail (libc.so.6 + 0x367b6)
>                 #5  0x00007efd76778407 snd_pcm_drain (libasound.so.2 + 0x5b407)
>                 #6  0x0000000001002d3b _ZN12_GLOBAL__N_1L11alsaCleanupEv (.mscore-wrapped + 0xc02d3b)
>                 #7  0x000000000100f171 _ZN2mu5audio16LinuxAudioDriver25setOutputDeviceBufferSizeEj (.mscore-wrapped + 0xc0f171)
> ...
> ```

Also, I think we should try to resolve this issue. @viraptor can you share your complete config maybe, and try this recommendation:

> You can also try to add pipewire to your buildInputs and see if it helps..
