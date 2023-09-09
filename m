From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xash3d: init at unstable-2023-06-13
Date: Sat, 09 Sep 2023 20:23:14 +0000
Message-ID: <238392.c1712593931@nixpkgs.nixlore.dev>
In-Reply-To: <238392@nixpkgs.nixlore.dev>
References: <238392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238392#issuecomment-1712593931
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've tested it and it currently seems to work fine with the OpenGL renderer, however the software renderer crashes with no real stack trace (other than originating from /nix/store/zns2rxbqx6fx9qi8x6kk9dlkdpnyivsj-xash3d-unwrapped-unstable-2023-07-02/lib/xash3d/libref_soft.so which appears to be/be related to the software renderer.
> > I've not been able to further debug the issue, and I don't see any open issues on the source repository about this, so I'm inclined to believe that this is a bug of the derivation being built, rather than a bug in the source code.
> > @TheBrainScrambler did you try running this under different settings, such as using the software renderer?
> > To be clear, the software renderer crashes upon loading any level. It does not crash in the menu itself.
> 
> To be honest I didn't test it until now, forgot that one defaults to true ... But I've just did and apart from the fact that it looks ugly it works fine for me. I've tested this with valve and bshift. So this must be an issue on your side I guess ? I've tried for both to load the hazard course, and for valve I loaded the final boss fight too.
> 
> I should also document that I didn't test the other renderers, those that default to false. Will do this when I can.
> 
> EDIT: added a small comment above those flags that I didn't test. Thus people can still use them if they want, but it's now explicit that I didn't test those.

That's all possible. I did try running it with LD_DEBUG=libs and when it crashed, the following lines were output. If they're entirely related, I do not know, but it would definitely be a good indicator of the issue. If this is caused by this build process or not, I can't say for sure of course.

Additionally, I'd like to point out that if it works for you, then it should surely also work on my end, bar any hardware related issues (which I do not believe this to be).

Anyway, here's the output for posterity:

```
     42034:     calling init: /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so
     42034:
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: InitVGUISupportAPI (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: GetClientAPI (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: F (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: HUD_ChatInputPosition (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: HUD_GetRenderInterface (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: HUD_ClipMoveToEntity (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/cl_dlls/client_amd64.so: error: symbol lookup error: undefined symbol: IN_ClientTouchEvent (fatal)
     42034:
     42034:     calling fini: /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so [0]
     42034:
     42034:
     42034:     calling init: /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so
     42034:
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so: error: symbol lookup error: undefined symbol: GetNewDLLFunctions (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so: error: symbol lookup error: undefined symbol: Server_GetBlendingInterface (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so: error: symbol lookup error: undefined symbol: Server_GetPhysicsInterface (fatal)
     42034:     /nix/store/ngpwaaqf8vr94ql5bmzqz839a1ggkrw6-hlsdk-valve-unstable-2023-07-17/valve/dlls/hl_amd64.so: error: symbol lookup error: undefined symbol: SV_SaveGameComment (fatal)
Ver: Xash3D FWGS 0.20 (build -12874-notset, linux-amd64)
Crash: signal 11 errno 0 with code 1 at 0x78 (nil)
Ver: Xash3D FWGS 0.20 (build -12874-notset, linux-amd64)
Crash: signal 11 errno 0 with code 1 at 0x78 (nil)
Stack backtrace:
Stack backtrace:
 1: 0x7f603040f005 (/nix/store/zns2rxbqx6fx9qi8x6kk9dlkdpnyivsj-xash3d-unwrapped-unstable-2023-07-02/lib/xash3d/libref_soft.so)
 1: 0x7f603040f005 (/nix/store/zns2rxbqx6fx9qi8x6kk9dlkdpnyivsj-xash3d-unwrapped-unstable-2023-07-02/lib/xash3d/libref_soft.so)
```
