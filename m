From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [20.09] kdeApplications: Use latest qt515 by default
Date: Sat, 05 Dec 2020 02:09:57 +0000
Message-ID: <102347.c739107184@nixpkgs.nixlore.dev>
In-Reply-To: <102347@nixpkgs.nixlore.dev>
References: <102347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102347#issuecomment-739107184
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand. So is there a problem now or not?

Yes, there is a problem, but I admit it is not the problem I originally thought. Here is the real problem: Plasma packages have been changed to use Qt 5.15!

```
$ nix-store --query --references $(nix-build --no-out-link -A plasma5.kwin) | grep 'qt'
/nix/store/brj4907l6gqc9ybm87xfq8xjvwy49zal-qtbase-5.15.0
/nix/store/f053wk2nnd2jbj7qry406vlsw25kxjng-qtx11extras-5.15.0
/nix/store/3df5ckc81mv483h135001vamd3b2isjg-qtbase-5.15.0-bin
/nix/store/vna7la11hsfk7ngi6wcml292iv5aq3yj-qtdeclarative-5.15.0
/nix/store/821x5f1mbkhivj3lhm8knlvyfb9zmw3d-qttools-5.15.0-bin
/nix/store/r0q303084y8yrm0fp7cs0i4zhd26d9d5-qtquickcontrols-5.15.0
/nix/store/rdjpx7ihfhy57wzfl1wlald22d48srcm-qtdeclarative-5.15.0-bin
/nix/store/cjhdg9chljbsk97kh2f6ixqgzj919gwj-qtsvg-5.15.0
/nix/store/xsrcic7gw9qapchip8slwvy5wnbrsnih-qtsvg-5.15.0-bin
/nix/store/ya0v5fwbbwflpyaf1rx19fdfpk4ghrvs-qtwayland-5.15.0-bin
/nix/store/1jvp0jp59y3fma32d5qk2nbfyiwm5ani-qtgraphicaleffects-5.15.0
/nix/store/6aal08ag6xsz8nyk4cavayhbrlcv6nj6-qtquickcontrols2-5.15.0-bin
/nix/store/5ajwvq9hk623xhdm4q5snzjq1j9v70fr-qtwebengine-5.15.0-bin
/nix/store/v27nwfy8rwcscw1a9pxwwp6bqs4ay916-qtmultimedia-5.15.0-bin
/nix/store/7crdwnqrc6pcs6a05lw3arnj8vid33ld-qtvirtualkeyboard-5.15.0
/nix/store/gsgyizlna2yqylhp06f3qayg5w5kk0j4-qtwebchannel-5.15.0-bin
/nix/store/rvxhn4d0gr95cpfd6ad4brj631r7smhi-qtlocation-5.15.0-bin
/nix/store/a96lh8zrfzdgs8cy7741szi7b1am4g2j-qtsensors-5.15.0-bin
/nix/store/zlmyaa31ihyxcfqihrf186zk5d0dq24a-breeze-qt5-5.18.5
/nix/store/dnvjmrlmyjzz47442fiylhg8yic2pcwx-breeze-qt5-5.18.5-bin
/nix/store/icmfnhxwmvvd10saz257wkxyxj7xhnpn-qtxmlpatterns-5.15.0
```

Plasma 5.18 does not officially support Qt 5.15. The packages can build with Qt 5.15, but upstream does not test them with that version. My own testing revealed a lot of glitches. We intentionally released NixOS 20.09 with Plasma 5.18 built with Qt 5.12, because my view was that Plasma 5.18 built with Qt 5.15 was not stable. ~It would seem that somewhere along the way, my judgement was overridden by a higher power, who did not deign to make themselves known.~

**EDIT:** Oh, I guess (contrary to the title) this pull request _also_ makes Plasma use Qt 5.15? :open_mouth: 

> You are ignoring the fact that some people in the past have added packages which they considered back then as applications and they used `libsForQt5.callPackage` in all-psckages (as explained in the manual, ex 15.12), and only afterwards someone else used them as inputs.

I am not ignoring that. People add packages all the time that are broken in subtle ways; broken in ways that we don't realize until later. **I** add packages sometimes that are broken in subtle ways. I expect that to happen. We should find ways to make it easier for people to do the right thing. We should fix the broken packages as we find them. I think people want to package things the right way, and I think they look for examples in Nixpkgs when they do it, so we should **not** make more broken packages (bad examples) for them to follow. In my view, this does not make good examples. However, in light of the above changes (moving everything to Qt 5.15) then my comments in this paragraph are irrelevant and may safely be ignored. :shrug:
