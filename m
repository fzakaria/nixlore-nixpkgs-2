From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lv2: reduce closure
Date: Sun, 13 Feb 2022 19:50:04 +0000
Message-ID: <159875.c1038384634@nixpkgs.nixlore.dev>
In-Reply-To: <159875@nixpkgs.nixlore.dev>
References: <159875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159875#issuecomment-1038384634
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like removing `gtk2` disables building UI module for `$out/lib/lv2/eg-sampler.lv2` (`<http://lv2plug.in/plugins/eg-sampler#ui>`) and the whole `$out/lib/lv2/eg-scope.lv2` (`<http://lv2plug.in/plugins/eg-scope>`).

Using https://cs.github.com/, I was only able to found few uses of `eg-sample` (mostly tests):

- https://github.com/drobilla/ingen/blob/b760e11d5f9f4d25919a566ef727164da4376062/tests/connect_disconnect_node_patch.ttl#L19
- https://github.com/elk-audio/sushi/blob/364ebc2f7191fa4a990b5b91e6a430efb991a2db/test/unittests/library/lv2_wrapper_test.cpp#L289-L294
- https://github.com/odahoda/noisicaa/blob/a9a3fdf03a144f6f09faa5b3f397a0b821e6c8c1/noisicaa/bindings/lilv_test.pyx#L115
- https://github.com/devnexen/ardour/blob/7fef56554d708fb5fb66d25d408c5f7f5d2db214/plugin_metadata/plugin_tags#L1353

`eg-scope` is even rarer:

- https://github.com/falkTX/Carla/blob/b8d38e395c215eed189a4849972f90af810ef971/source/tests.old/CarlaUtils2.cpp#L88
- https://github.com/OpenMusicKontrollers/lv2lint/blob/7fd756b8dae08a1eaabc7434119c847774b821c4/README.md
- https://github.com/devnexen/ardour/blob/7fef56554d708fb5fb66d25d408c5f7f5d2db214/plugin_metadata/plugin_tags#L1351-L1352

None of those seem to use the UIs, unless I am missing something.

Looking at http://lv2plug.in/ns/extensions/ui and https://github.com/lv2/lv2/tree/6cefc7df1a6158c79d23029df183c09b10b88cad/lv2/ui, it does not really look like there is any linking done anywhere in lv2, and that ui plug-ins actually do most of the work themselves – lv2 only takes care of ¿dispatching the correct UI? and holding an opaque pointer.
