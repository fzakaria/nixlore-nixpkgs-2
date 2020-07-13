From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] rocm-opencl-icd: init at 3.5.0
Date: Mon, 13 Jul 2020 16:38:09 +0000
Message-ID: <92914.c657665292@nixpkgs.nixlore.dev>
In-Reply-To: <92914@nixpkgs.nixlore.dev>
References: <92914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92914#issuecomment-657665292
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk You are selling yourself short: this cleanup you've done is fantastic! So many things that I stumbled around trying to figure out and fix, you've made comprehensible. I would very much like to upstream these changes into `nixos-rocm` if we are indeed going to continue using the overlay for development.

High-level comments:

- Should we rename `rocr` and `roct`? These are the prefixes of their upstream repositories, but we could name them `rocm-runtime` and `rocm-thunk` or something. Confusion with `rocclr` seems hard to avoid, and I like the short names, but if we did want to change them now is a good time.

- Do we need `llvm-outputs.patch`? I understand it is from the `nixpkgs` LLVM packaging, but I'm not sure I understand how it comes into play.

- I think we should include `hip-clang` here, if possible. It is a small build, and arguably the key piece of the ROCm stack since it makes building CUDA source so straightforward. It used to be quite the circus to build it, but as of 3.5 it is a much better story.

- How do you want to handle `rocr-ext`? This is very often a key issue for OpenCL development since it is required for Image support. The huge issue is that it is not open source. If we don't have it here, I worry that would-be nixpkgs users of OpenCL would be forced to turn to `nixos-rocm` before they are able to do anything. Additionally, support for `darktable`, for example, requires that image support. A large swath of the broader OpenCL ecosystem needs image support, and we do have it in `nixos-rocm`, but with the caveat that there is the proprietary software question.

- We probably need some documentation associated with configuring NixOS to use ROCm. Things like having to reboot to get OpenCL working (I think this is still the case), are perennial gotchas. Perhaps this belongs in Chapter 16 of the nixpkgs manual.

Again, I am so impressed by and grateful for the work you've done here in cleaning up these derivations. What was before an instance of shipping the MVP is here something much closer to a designed and thought-through artifact.
