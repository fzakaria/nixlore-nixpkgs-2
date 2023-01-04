From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lsp-plugins, provide version-less file names.
Date: Wed, 04 Jan 2023 01:16:32 +0000
Message-ID: <208960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208960
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every time there's a version bump it breaks scripts and other things, a versionless lib would go a long way in making it easy to maintain references, especially for "ad-hoc" software like DAWs, that load plugins outside of nix's control.

currently I only have ` /run/current-system/sw/lib/ladspa/lsp-plugins-ladspa-1.2.4.so` in my environment, and pipewire breaks, because I have to have a reference to the file name inside it's config.

```
   {
                            type = ladspa
                            name = compress
                            plugin = lsp-plugins-ladspa-1.2.3
                            label = "http://lsp-plug.in/plugins/ladspa/compressor_stereo"
                            control = {
                                "Attack threshold (G)" = 0.0316
                                "Attack time (ms)"      = 12
                                "Knee (G)"             = 0.2585
                                "Release time (ms)"     = 250
                                "Ratio"            = 4
                                "Makeup gain (G)"      = 4
                                }
                         }
```

I would much prefer if all I had to do was specify `lsp-plugins-ladspa`, and version management can be delegated to Nix(OS), by passing the package to the service & systemPackages.

@magnetophon

---
GitHub: https://github.com/NixOS/nixpkgs/issues/208960
