From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `code-server` partially broken following 4.x upgrade
Date: Wed, 26 Jan 2022 04:55:06 +0000
Message-ID: <156814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156814
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

Previously I had a fully working setup of `code-server` 3.x. After upgrading to 4.x, it still works-ish, but many things involving extensions don't work.

### Steps To Reproduce

1. Add this to your `configuration.nix`:
```nix
{
  services.code-server = {
    auth = "none";
    enable = true;
    port = 8081;
    user = "my_user";
  };
}
```
2. Open `http://localhost:8081`
3. Open a markdown file
4. CTRL+SHIFT+P, `Markdown: Open Preview`
5. Observe that "Activating Extensions" shows up for a few second in the status bar, then disappears and nothing happens

Also affects `TypeScript: Select TypeScript Version`.

### Expected behavior

Markdown preview should open or TypeScript version select dialog should pop up.

### Additional context

I notice in when loading in the browser, I get a 404 on `http://127.0.0.1:8081/static/stable/out/vs/workbench/services/extensions/worker/httpWebWorkerExtensionHostIframe.html?&vscodeWebWorkerExtHostId=621a0e7a-8957-44e7-a901-bdb25f146a47`. If I remove `stable/` from the URL it loads some HTML.

The console has this error: `webWorkerExtensionHost.ts:184 The Web Worker Extension Host did not start in 60s, that might be a problem.`.

The same basic setup works [in Docker](https://coder.com/docs/code-server/latest/install#docker), so it doesn't seem to be a bug with `code-server`.

### Notify maintainers

@dguenther @offlinehacker 

### Metadata

```yaml
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.93, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `"home-manager, nixos-22.05pre348581.c07b471b52b"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156814
