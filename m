From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] discourse: 2.6.5 -> 2.7.0
Date: Mon, 24 May 2021 22:53:15 +0000
Message-ID: <124313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124313
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to update Discourse because there is a new version https://blog.discourse.org/2021/05/discourse-2-7-released

But there is trouble building it:
```
$ nix-build -A discourse
...
ERROR:  Error installing /nix/store/k78hs7bkd7cw83k93gxl79fmbdapdl2m-libv8-node-15.14.0.1.gem:
        ERROR: Failed to build gem native extension.

    current directory: /nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/ext/libv8-node
/nix/store/p4pclmv1gyja5kzc26npqpia1qqxrf0l-ruby-2.7.3/bin/ruby -I /nix/store/p4pclmv1gyja5kzc26npqpia1qqxrf0l-ruby-2.7.3/lib/ruby/2.7.0 -r ./siteconf20210524-9-t4qc8s.rb extconf.rb
creating Makefile
==== in /nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/ext/libv8-node
==== running /nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/libexec/download-node
/nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/libexec/download-node: line 44: curl: not found
/nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/ext/libv8-node/builder.rb:12:in `build_libv8!': failed to download node 15.14.0 (Libv8::Node::BuilderError)
        from /nix/store/jja57wnp15h5i3l4hgz0wwwdyhgz2iw5-ruby2.7.3-libv8-node-15.14.0.1/lib/ruby/gems/2.7.0/gems/libv8-node-15.14.0.1/ext/libv8-node/location.rb:30:in `install!'
        from extconf.rb:9:in `<main>'

extconf failed, exit code 1
```
Looks [libv8-node](https://github.com/sqreen/ruby-libv8-node) is failing to download Node as it installs. I looked at the source code for the gem and don't see any flags to set to disable this. Maybe we need to patch it. What do you think @talyz?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/124313
base-commit: 7cb8324a9124b0ee38c97d690e90d1ac571d8c69
