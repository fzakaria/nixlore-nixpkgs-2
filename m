From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: Give it a `pname`
Date: Fri, 21 Aug 2020 15:24:44 +0000
Message-ID: <95875.c678349577@nixpkgs.nixlore.dev>
In-Reply-To: <95875@nixpkgs.nixlore.dev>
References: <95875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95875#issuecomment-678349577
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 , @jonringer

Sorry, it's unclear to me what the conclusion of the thread is:
  1. Remove `name` and that's it;
  2. Or remove `name`, and set `pname = targetPrefix + basename;`.

##### 1.

Breaks the original behavior.
Still somewhat path of least resistance in terms of amount of edit in this PR, but unsure what the consequence might be on `nixpkgs`.

##### 2.

Seems to conserve original behavior... But I don't know how to test it:
  * Help: Is there a way to call `nix-build` to have a different `stdenv.buildPlatform`?
  * Questions:
    - Is verifying the assertion `(builtins.parseDrvName name).name == pname` satisfactory?
    - What about the name of the binaries en the `PATH`? If we are going down the road of distinguishing between cross compiled `gdb` from a "host compliant" one, wouldn't that be consistent to have separate commands `gdb`, `<PLATFORM>-gdb` in a shell? (I don't see any logic doing that in the expression - I might very well be missing something)

Thanks for your help and feedback :slightly_smiling_face:
