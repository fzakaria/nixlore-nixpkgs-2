From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ardour_5 fails to build: error: invalid conversion from 'volatile void*' to 'void*'
Date: Sun, 26 Sep 2021 16:40:55 +0000
Message-ID: <139549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139549
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ardour_5` fails to build as https://hydra.nixos.org/build/154269027
```
/build/ardour-ae0dcdc/libs/pbd/pbd/rcu.h:155:7:   required from here
/nix/store/4flv6b6bj6wc4jqbw74xp83ywpkc8mwp-glib-2.68.4-dev/include/glib-2.0/glib/gatomic.h:206:45: error: invalid conversion from 'volatile void*' to 'void*' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-fpermissive-fpermissive8;;]
  206 |     __atomic_compare_exchange_n ((atomic), &gapcae_oldval, (newval), FALSE, __ATOMIC_SEQ_CST, __ATOMIC_SEQ_CST) ? TRUE : FALSE; \
      |                                             ^~~~~~~~~~~~~
      |                                             |
      |                                             volatile void*
/build/ardour-ae0dcdc/libs/pbd/pbd/rcu.h:167:14: note: in expansion of macro 'g_atomic_pointer_compare_and_exchange'
  167 |   bool ret = g_atomic_pointer_compare_and_exchange (&RCUManager<T>::x.gptr,
      |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
```
There is an invasive change that fixed it in newer version: https://github.com/Ardour/ardour/commits/master/libs/pbd/pbd/g_atomic_compat.h . But maybe it's a good time to remove old `5` version?

### Notify maintainers

@cillianderoiste @fps

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: ardour_5
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/139549
