From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gstreamer 1.18.0: Build documentation?
Date: Thu, 01 Oct 2020 17:48:40 +0000
Message-ID: <98769.c702296551@nixpkgs.nixlore.dev>
In-Reply-To: <98769@nixpkgs.nixlore.dev>
References: <98769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98769#issuecomment-702296551
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some progress. I applied the `install: true` patch for core gstreamer, and also set `-Ddoc=enabled` meson flag, and:

```
Running custom install script '/build/gstreamer-1.18.0/libs/gst/helpers/ptp_helper_post_install.sh libexec/gstreamer-1.0 capabilities /nix/store/1gqma4lfw8g4p9a6sw8n2a9dd1v4m8nn-libcap-2.27/bin/setcap'
Calling /nix/store/1gqma4lfw8g4p9a6sw8n2a9dd1v4m8nn-libcap-2.27/bin/setcap cap_net_bind_service,cap_net_admin+ep /nix/store/f8ayhlfp20ij0pchs32mli4ysm3cb4zc-gstreamer-1.18.0/libexec/gstreamer-1.0/gst-ptp-helper
unable to set CAP_SETFCAP effective capability: Operation not permitted
Running custom install script '/nix/store/1ivl94srr4rrpdsdzby4mrjwjpv1zx3g-meson-0.55.1/bin/meson --internal hotdoc --install base-doc/html --name base --builddir /build/gstreamer-1.18.0/build/docs /nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/bin/hotdoc run --conf-file base-doc.json'
WARNING(B: [gi-extension]: (missing-gir-include): Couldn't find a gir for Gst-1.0.gir
An unknown error happened while building the documentation and hotdoc cannot recover from it. Please report a bug with this error message and the steps to reproduce it
Traceback (most recent call last):
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/run_hotdoc.py", line 294, in execute_command
    app.run()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/run_hotdoc.py", line 107, in run
    self.project.setup()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/core/project.py", line 183, in setup
    extension.setup()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 190, in setup
    self.__scan_sources()
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 943, in __scan_sources
    self.__scan_node(root)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 938, in __scan_node
    self.__scan_node(cnode)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 938, in __scan_node
    self.__scan_node(cnode)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 913, in __scan_node
    self.__create_structure(GIClassSymbol, node, gi_name)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 780, in __create_structure
    res = self.__create_class_symbol(node, gi_name,
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/gi_extension.py", line 818, in __create_class_symbol
    hierarchy = get_klass_parents(gi_name)
  File "/nix/store/54k5rw7vn8rz54a2kr6xylwc61fawqwx-hotdoc-0.12.2/lib/python3.8/site-packages/hotdoc/extensions/gi/node_cache.py", line 115, in get_klass_parents
    __get_parent_link_recurse(parents[0], res)
TypeError: 'dict_keyiterator' object is not subscriptable
FAILED: meson-install 
/nix/store/1ivl94srr4rrpdsdzby4mrjwjpv1zx3g-meson-0.55.1/bin/meson install --no-rebuild
ninja: build stopped: subcommand failed.
```

I'm considering both contacting gstreamer folks that this `install: ` value should be get the value of `get_option('doc')` or alike. Perhaps we should contact them regarding the hotdoc error as well?

I had a [feeling](https://gitlab.freedesktop.org/gstreamer/gstreamer/blob/220ce9c3fdcc8d85a87936c2a6696044064ecbed/docs/meson.build#L44-45) that downgrading hotdoc to 0.11.0 would help, but it didn't.
