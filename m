From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: disable trampoline generation when installing packages
Date: Mon, 15 Feb 2021 19:08:14 +0000
Message-ID: <109370.c779403932@nixpkgs.nixlore.dev>
In-Reply-To: <109370@nixpkgs.nixlore.dev>
References: <109370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109370#issuecomment-779403932
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One idea to reduce duplication would be to try this workaround Andrea suggested in an earlier bug: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=44238#8

@flatwhatson From the above bug, I assume you were doing the trampoline precompilation for Guix packaging reasons. From your experience, are we missing a solution here? We are having trouble with packages that `require` other packages with top-level advices, causing trampoline compilations at package install time (the infrastructure currently expects eln files to be generated only when `batch-native-compile`ing).
