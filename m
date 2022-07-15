From: "WizardNaiJi" <WizardNaiJi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pleroma: Native CAPTCHA doesn't work
Date: Fri, 15 Jul 2022 17:51:56 +0000
Message-ID: <181618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181618
X-GitHub-Login: WizardNaiJi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Pleroma fails to receive expected captcha on its registration page. The request returns "500 Internal Sever Error".

We find the bug in 21.11 and 22.05, but not in 21.05 where OTP package was used.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup Pleroma using [NixOS Manual 22.05](https://nixos.org/manual/nixos/stable/index.html#module-services-pleroma) and workaround from #170805.
2. Make sure registration is open and native captcha is required.
3. Go to registration page.
4. See that captcha fails to work.

Our own config is available [here](https://git.selfprivacy.org/SelfPrivacy/selfprivacy-nixos-config/src/commit/3585911798502ba544bdb4b15c068278591e5f52/social).

### Expected behavior
Registration page captcha is generated.

### Screenshots
![image](https://user-images.githubusercontent.com/36368961/179275888-0c3ac2ad-f59a-4c3e-b1c3-bfe5187f8fa0.png)

### Additional context
```
[info] GET /api/pleroma/captcha
request_id=FwIQNnoy9b_ROLwAABER [info] GET api/v1/pleroma/captcha
request_id=FwIQNnpPeQjROLwAABEh [error] Internal server error: %ErlangError{original: :enoent}
request_id=FwIQNnpPeQjROLwAABEh [error] Internal server error: %Protocol.UndefinedError{description: "", protocol: Phoenix.HTML.Safe, value: %{errors: %{detail: "Internal server error"}}}
request_id=FwIQNnpPeQjROLwAABEh [info] Sent 500 in 31ms
```

### Notify maintainers
@NinjaTrappeur
@Duponin
@yu-re-ka 
@Kloenk 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka), 22.05.1711.c06d5fa9c60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05.1711.c06d5fa9c60"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/181618
