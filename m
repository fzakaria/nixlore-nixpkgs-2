From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid setuptools_scm
Date: Thu, 23 Jul 2020 19:36:48 +0000
Message-ID: <93688.c663194310@nixpkgs.nixlore.dev>
In-Reply-To: <93688@nixpkgs.nixlore.dev>
References: <93688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93688#issuecomment-663194310
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay :-) 

The fetchers usually don't include the `.git` folder (except if `leaveDotGit` is set to true), so if `setuptools_scm` is used, it'll complain about not being able to find its version (which is why one then needs to set `SETUPTOOLS_SCM_PRETEND_VERSION`.

If there's any remaining occurences where we rely on `.git` being around for `setuptools_scm`, these should be fixed.
