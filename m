From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shared-mime-info: 1.13.1 -> 2.1
Date: Wed, 16 Jun 2021 20:41:43 +0000
Message-ID: <126050.c862708761@nixpkgs.nixlore.dev>
In-Reply-To: <126050@nixpkgs.nixlore.dev>
References: <126050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126050#issuecomment-862708761
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this does break cross-compilation. I'll see if I can do anything about that. The first thing that I see is that libxml2 seems to be required in the nativeBuildInputs now, but after that it tries to run the update-mimedb tool, which is not configured correctly in meson as a tool that might need to be run on the 'build' platform (the terminology keeps confusing me...).

That's something that (ideally) needs to be addressed upstream though, I'll check if I can convince them to fix that :).

shared-mime-info 1.13.1 did seem to cross-compile ok.
