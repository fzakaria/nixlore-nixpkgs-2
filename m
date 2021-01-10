From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert dockertools from Docbook to CommonMark
Date: Sun, 10 Jan 2021 05:26:03 +0000
Message-ID: <105759.c757419599@nixpkgs.nixlore.dev>
In-Reply-To: <105759@nixpkgs.nixlore.dev>
References: <105759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105759#issuecomment-757419599
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @bryanasdev000, thanks for picking this up. Are you still working on this? If you're stuck, you could create a draft PR so someone can help, or if you've changed your mind that's also ok.

Hi @roberth, I followed your suggestion to create a draft PR, at the moment I'm stuck in two things, the first is how to create a note and the second reference errors during the build of the documentation.

For the first, pandoc created notes with the following formats: `::: {.note} Using this parameter requires the kvm device to be available. :::`, in this case I should use the default way to create notes in markdown (using `> **_NOTE:_**`) or wrap this in docbook way?

If I remove the references that generate the error below, I can verify that using the markdown format, this note is styled differently from the rest of the documentation.

And for the build errors, here is log:
```
...
warning: failed to load external entity "functions/library/generated/overrides/lib.options.showOption.xml"
jing doc-support/result/docbook.rng manual-full.xml
/build/doc/manual-full.xml:13148:59: error: IDREF "ex-dockerTools-buildImage-runAsRoot" without matching ID
/build/doc/manual-full.xml:12728:49: error: IDREF "ex-dockerTools-buildImage" without matching ID
make: *** [Makefile:29: validate] Error 1
builder for '/nix/store/yajds5xax6hjdjdqm4y23xvkvhpbr36r-nixpkgs-manual.drv' failed with exit code 2
error: build of '/nix/store/yajds5xax6hjdjdqm4y23xvkvhpbr36r-nixpkgs-manual.drv' failed
```
For this I tried `(see <xref linkend="ex-dockerTools-buildImage"/>)`  per #105243 but build fails with same error.

Any help is appreciated.
