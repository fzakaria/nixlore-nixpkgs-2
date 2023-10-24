From: "thanhnguyen2187" <thanhnguyen2187@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JFX program (Jabref) builds but won't run
Date: Tue, 24 Oct 2023 13:25:03 +0000
Message-ID: <220470.c1777200497@nixpkgs.nixlore.dev>
In-Reply-To: <220470@nixpkgs.nixlore.dev>
References: <220470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220470#issuecomment-1777200497
X-GitHub-Login: thanhnguyen2187
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi. Sorry for digging this up, but I'm having the same error for starting a JFX application inside Intellij IDEA, where `libglassgtk3` is unable to find `libXtst.so.6` (or `libXtst`).

```
Loading library glassgtk3 from resource failed: java.lang.UnsatisfiedLinkError: /home/thanh/.openjfx/cache/17.0.6/libglassgtk3.so: libXtst.so.6: cannot open shared object file: No such file or directory
java.lang.UnsatisfiedLinkError: /home/thanh/.openjfx/cache/17.0.6/libglassgtk3.so: libXtst.so.6: cannot open shared object file: No such file or directory
	at java.base/jdk.internal.loader.NativeLibraries.load(Native Method)
	at java.base/jdk.internal.loader.NativeLibraries$NativeLibraryImpl.open(NativeLibraries.java:388)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:232)
	at java.base/jdk.internal.loader.NativeLibraries.loadLibrary(NativeLibraries.java:174)
	at java.base/java.lang.ClassLoader.loadLibrary(ClassLoader.java:2389)
	at java.base/java.lang.Runtime.load0(Runtime.java:755)
	at java.base/java.lang.System.load(System.java:1953)
...
```

My hack to resolve this involves:

- Make sure that there is `libXtst` within your `/nix/store` (`/nix/store/96p0ggnqip216j5pydc1krx8j4af88ql-libXtst-1.2.3/lib/` for example)
- Add the path to `LD_LIBRARY_PATH`:

  ```shell
  export LD_LIBRARY_PATH=$LD_LIBRARY_PATH:/nix/store/96p0ggnqip216j5pydc1krx8j4af88ql-libXtst-1.2.3/lib/
  ```

- Start Intellij IDEA from the shell.

I felt like this is worth a separate issue (Intellij and JFX related), but wanted to ask it here first.

Many thanks!
