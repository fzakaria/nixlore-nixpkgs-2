From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kernel: allow to be built on remote builder
Date: Wed, 02 Dec 2020 10:50:11 +0000
Message-ID: <105675.r542714453@nixpkgs.nixlore.dev>
In-Reply-To: <105675@nixpkgs.nixlore.dev>
References: <105675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105675#pullrequestreview-542714453
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that for such a small change scoped in a technical part of nixpkgs this is okay.

But this comes with several unanswered questions.
1. Using overrides here is wrong. If there are valid cases for flipping `preferLocalBuild` and `allowSubstitutes` in writeTextFile, then we should make it configurable in writeTextFile.
2. It is unclear why this code prevents the remote build of cross kernel builds. Is it because
   a. it comes with stdev.shell that has the wrong architecture and cannot execute remotely ?
   b. It also contains `allowSubstitutes=false` which prevents nix from uploading that file on the remote server ?
   c. Nix plays badly with the mix of options anyway.
3. There appears to be some mis-classification iof this script. It appears to be a nativeBuildInput, while the way it is used (an antiquotation) makes it a normal build input by default. Could the problem come from there instead ?

Please forgive my lack of knowledge on remote cross compilation if need be. But I think there is an opportunity to gain some knowledge here. An possibly generalize the issue.
