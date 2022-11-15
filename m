From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mastodon: Many different segfaults in puma and sidekiq threads
Date: Tue, 15 Nov 2022 14:25:00 +0000
Message-ID: <201326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201326
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The sidekiq and puma threads launched by mastodon often crash with Segmentation Fault, sometimes several times per hour.

I'm unsure whether this is a nixpkgs, mastodon or ruby on rails issue.

### Steps To Reproduce


```
$ journalctl -b | grep "Segmentation"
Nov 06 16:24:48 manuelbaerenz sidekiq[161522]: /nix/store/yq9lrqbw76fc1s280jxlzn5j5d2n8hz9-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/blurhash-0.1.6/lib/blurhash.rb:10: [BUG] Segmentation fault at 0x00007f9bb56b6000
Nov 07 02:31:44 manuelbaerenz sidekiq[260985]: /nix/store/yq9lrqbw76fc1s280jxlzn5j5d2n8hz9-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/blurhash-0.1.6/lib/blurhash.rb:10: [BUG] Segmentation fault at 0x00007f1b6ce35000
Nov 07 08:03:43 manuelbaerenz sidekiq[268947]: /nix/store/yq9lrqbw76fc1s280jxlzn5j5d2n8hz9-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/blurhash-0.1.6/lib/blurhash.rb:10: [BUG] Segmentation fault at 0x00007fc9334b2000
Nov 07 17:44:59 manuelbaerenz sidekiq[274119]: /nix/store/yq9lrqbw76fc1s280jxlzn5j5d2n8hz9-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/blurhash-0.1.6/lib/blurhash.rb:10: [BUG] Segmentation fault at 0x00007faafb651000
Nov 07 20:13:40 manuelbaerenz puma[306877]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/activesupport-6.1.6/lib/active_support/core_ext/object/json.rb:40: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 20:18:43 manuelbaerenz puma[306874]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/activerecord-6.1.6/lib/active_record/statement_cache.rb:127: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 20:27:04 manuelbaerenz puma[307233]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/slice.rb:68: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 20:30:24 manuelbaerenz puma[307044]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/slice.rb:68: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 20:56:21 manuelbaerenz puma[307549]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/context.rb:34: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 20:58:10 manuelbaerenz puma[307622]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/source.rb:43: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 21:02:09 manuelbaerenz puma[308522]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/activesupport-6.1.6/lib/active_support/messages/rotator.rb:15: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 21:40:53 manuelbaerenz puma[308576]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/base.rb:90: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 21:43:09 manuelbaerenz puma[308704]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/kt-paperclip-7.1.1/lib/paperclip/url_generator.rb:46: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 21:56:14 manuelbaerenz puma[309795]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/jsonapi-renderer-0.2.2/lib/jsonapi/include_directive.rb:44: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 22:20:12 manuelbaerenz puma[309846]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/base.rb:90: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 22:52:03 manuelbaerenz puma[310189]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/activesupport-6.1.6/lib/active_support/hash_with_indifferent_access.rb:302: [BUG] Segmentation fault at 0x0000000000001062
Nov 07 23:50:06 manuelbaerenz puma[311031]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/base.rb:90: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 00:14:43 manuelbaerenz puma[313224]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/activerecord-6.1.6/lib/active_record/associations/association.rb:184: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 00:46:51 manuelbaerenz puma[314247]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/slice.rb:68: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 01:19:22 manuelbaerenz puma[314599]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/base.rb:90: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 02:30:06 manuelbaerenz puma[315080]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/base.rb:90: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 05:35:53 manuelbaerenz puma[315555]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/atoms/context.rb:70: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 05:50:24 manuelbaerenz puma[317125]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/parslet-2.0.0/lib/parslet/source.rb:75: [BUG] Segmentation fault at 0x0000000000001062
Nov 08 07:41:52 manuelbaerenz puma[321456]: /nix/store/5509myj3zz5ylri8zjvxp2ymjxyaq409-mastodon-gems-3.5.3/lib/ruby/gems/3.0.0/gems/active_model_serializers-0.10.13/lib/active_model/serializer.rb:417: [BUG] Segmentation fault at 0x0000000000001062
[...]
```

### Expected behavior

No segfaults.

### Notify maintainers

@happy-river @erictapen

### Metadata

Using this config: https://gitlab.com/turion/enigmanix/-/blob/f2bd3ba3946304be3aa4feb45c8be1c8974524da/specific/manuelbaerenz/mastodon.nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/201326
