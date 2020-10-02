From: "halturin" <halturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: df location
Date: Fri, 02 Oct 2020 13:14:51 +0000
Message-ID: <99387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99387
X-GitHub-Login: halturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
current location of 'df' is /run/current-system/sw/bin/df
but some application is expected to find it at /bin directory (Erlang, to be specific - https://github.com/erlang/otp/blob/maint-22/lib/os_mon/src/disksup.erl#L266 )

**To Reproduce**
Steps to reproduce the behavior:
1. install erlang
2. run erl shell
` $ erl `
3. in erl shell
`  1> application:ensure_all_started(os_mon). `
4. try to get info about available disks
`  2> disksup:get_disk_data(). `

you get empty result: []

**Expected behavior**
![image](https://user-images.githubusercontent.com/118860/94926750-8d415380-04c1-11eb-8cbd-b144c7dd5710.png)

**Screenshot of the problem**
![image](https://user-images.githubusercontent.com/118860/94926833-b19d3000-04c1-11eb-919f-440efd41eafd.png)

**Additional context**
as a workaround i created symlink manualy
`sudo ln -s  /run/current-system/sw/bin/df /bin/df`

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.67, NixOS, 21.03pre244669.5aba0fe9766 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244932.84d74ae9c9c"`
 - channels(taras): `"home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/99387
