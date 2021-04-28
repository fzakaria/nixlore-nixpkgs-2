From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] gstreamer: 1.18.2 -> 1.18.4
Date: Wed, 28 Apr 2021 23:08:20 +0000
Message-ID: <121097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121097
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

https://gstreamer.freedesktop.org/releases/1.18/#1.18.4

> GStreamer before 1.18.4 might access already-freed memory in error code paths when demuxing certain malformed Matroska files.

https://nvd.nist.gov/vuln/detail/CVE-2021-3497
https://gstreamer.freedesktop.org/security/sa-2021-0002.html

> GStreamer before 1.18.4 might cause heap corruption when parsing certain malformed Matroska files.

https://nvd.nist.gov/vuln/detail/CVE-2021-3498
https://gstreamer.freedesktop.org/security/sa-2021-0003.html

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
     ```
     /nix/store/9l3i8ss00cmmmcb3i6k30p373xsv64g9-python3.8-gst-python-1.18.4
     /nix/store/s92ls2cwzmkdvrq0p2d5696mprczzv9v-gst-devtools-1.18.4
     /nix/store/cdwi53sc3wq28a2rbxgf4ik2mhbi38x6-gst-editing-services-1.18.4
     /nix/store/mfvcnh2k9sn03k8smzjxdd7hp1avm6k3-gst-libav-1.18.4
     /nix/store/fyiy9k4jnsp505mhrqayi2a62z9ba5kf-gst-plugins-bad-1.18.2
     /nix/store/xjmy8mf7aqbam7s2iv9ip2af9ayqnida-gst-plugins-base-1.18.4
     /nix/store/jd9bbcrzhalf2wjvin2i3k5gy26lx7wq-gst-plugins-good-1.18.4
     /nix/store/x9hgxlj35srbix315q75j9dmhi7w1yav-gst-plugins-ugly-1.18.4
     /nix/store/zg6bc9chz1nqn73ivm8jik71fnr8k61z-gst-rtsp-server-1.18.4
     /nix/store/hh8gcvbrc6amhykr8rnlx0jqbsfidds6-gstreamer-vaapi-1.18.4
     /nix/store/2955v2jjnxpfsvf6qy8vkankcfdb9xkp-gstreamer-1.18.4
     /nix/store/cn5sn93mf0psiv0apr4py54dp9q38iqv-gstreamermm-1.10.0
     ```
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121097
base-commit: 9cf0393c377a4768960f16656ef023245d51532d
