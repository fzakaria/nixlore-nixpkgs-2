From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neard: fix build
Date: Sun, 05 Dec 2021 07:25:42 +0000
Message-ID: <147756.c986180569@nixpkgs.nixlore.dev>
In-Reply-To: <147756@nixpkgs.nixlore.dev>
References: <147756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147756#issuecomment-986180569
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a first step, I usually check project’s source code whether it contains `import gtk` (pygtk) or `import gobject` (pygobject2), or from `import gi; from gi.repository import Gtk` of modern `gobject-introspection`-based pygobject3. I also check the program’s changelog since major dependency upgrades tend to be mentioned.

Then I try to run the executables in `$out/bin/` or `$out/libexec/` directories – often such incompatibilities will show up at the beginning of program execution. And when execution fails and I am not sure the failure is related to the bump, I compare the execution with older known-good version.
