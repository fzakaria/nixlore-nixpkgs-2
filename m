From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: why3.withProvers : installation fails with "variable $src or $srcs should point to the source"
Date: Tue, 07 Dec 2021 20:36:22 +0000
Message-ID: <149402.c988246583@nixpkgs.nixlore.dev>
In-Reply-To: <149402@nixpkgs.nixlore.dev>
References: <149402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149402#issuecomment-988246583
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error message comes from the `unpackPhase` added by #134361 (ping @Stunkymonkey). It can be fixed by adding `dontUnpack = true;` to the derivation.

There is an other issue though, probably brought during the update to 1.4.0: you may want to also try the following change:
~~~
-    why3 config --detect-provers -C $out/share/why3/why3.conf
+    why3 config detect -C $out/share/why3/why3.conf
~~~
