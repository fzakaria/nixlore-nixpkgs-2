From: "999eagle" <999eagle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] organicmaps: 2023.06.04-13 -> 2023.08.18-8
Date: Wed, 23 Aug 2023 07:14:36 +0000
Message-ID: <250828.r1590907219@nixpkgs.nixlore.dev>
In-Reply-To: <250828@nixpkgs.nixlore.dev>
References: <250828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250828#pullrequestreview-1590907219
X-GitHub-Login: 999eagle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Result of `nixpkgs-review pr 250828` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- organicmaps

Apparently, the `world_feed_integration_tests` require `git` to download their test data during the build. This should be patched or disabled.
Relevant snippet from the build logs:
<pre>
[219/284] Linking CXX executable world_feed_integration_tests
FAILED: world_feed_integration_tests
: && /nix/store/n847wr4vj9f3nszbgnqz9n8w3vnnfmcd-gcc-wrapper-12.3.0/bin/g++ -O3 -DNDEBUG -fuse-ld=gold    -fdiagnostics-color=always transit/world_feed/world_feed_integration_tests/CMakeFiles/world_feed_integration_tests.dir/Unity/unity_0_cxx.cxx.o -o world_feed_integration_tests  libplatform.a  libbase.a  libworld_feed.a  libgenerator.a  librouting.a  libdescriptions.a  libtess2.a  libdrape_frontend.a libtransit.a  libtraffic.a  librouting_common.a  libshaders.a  libdrape.a  libsearch.a  libindexer.a  libeditor.a  libsearch.a  libindexer.a  libeditor.a  libstorage.a  libmwm_diff.a  libbsdiff.a  libge0.a  libopenlocationcode.a  libplatform.a  /nix/store/vdj63pdmwss2vvxliris26wnmr8ydyhi-qtbase-6.5.2/lib/libQt6Network.so.6.5.2  /nix/store/vdj63pdmwss2vvxliris26wnmr8ydyhi-qtbase-6.5.2/lib/libQt6Core.so.6.5.2  libgeometry.a  libcoding.a  libbase.a  libcppjansson.a  3party/jansson/jansson/lib/libjansson.a  libsuccinct.a  /nix/store/rjsqpffk8h0ps6sf1d8xi2yf68zik1yy-icu4c-73.2/lib/libicuuc.so  liboauthcpp.a  libminizip.a  /nix/store/6kb8765xi3mdwhrmygg20xlpzxc3pqai-zlib-1.2.13/lib/libz.so  libprotobuf.a  libpugixml.a  libexpat.a  -lm  /nix/store/rjsqpffk8h0ps6sf1d8xi2yf68zik1yy-icu4c-73.2/lib/libicui18n.so  /nix/store/02hc7ci2fdc404l0l4v89xsn6xys6sld-freetype-2.13.1/lib/libfreetype.so  libvulkan_wrapper.a  -ldl  libstb_image.a  libsdf_image.a  /nix/store/4psnynr2gp8piqsmpdpas58v5vf7r2dr-libGL-1.6.0/lib/libGLX.so  /nix/store/4psnynr2gp8piqsmpdpas58v5vf7r2dr-libGL-1.6.0/lib/libOpenGL.so  libopening_hours.a && cd /build/source/build/transit/world_feed/world_feed_integration_tests && test -d /build/source/data/world_feed_integration_tests_data/ || ( git clone https://github.com/organicmaps/world_feed_integration_tests_data.git /build/source/data/world_feed_integration_tests_data/ )
/bin/sh: git: not found
</pre>
