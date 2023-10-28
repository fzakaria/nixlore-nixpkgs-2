From: "Quoteme" <Quoteme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode: eamodio.gitlens can't load icons
Date: Sat, 28 Oct 2023 17:07:06 +0000
Message-ID: <218031.c1783872581@nixpkgs.nixlore.dev>
In-Reply-To: <218031@nixpkgs.nixlore.dev>
References: <218031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218031#issuecomment-1783872581
X-GitHub-Login: Quoteme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I researched into this as well. I am not really sure how @CedricFinance came to his conclusion, that the problem stems from vscode/vscodium not having permissions to load icons from specific places, if I understood him correctly. Neither do I know how we could test this hypothesis.

EDIT: I was stupid. It's because of the error 
```
vscode-file: Refused to load resource /nix/store/kd22v8wj9fv6f33zv2vg3rww8swbgmdv-vscode-extension-eamodio-gitle
ns-2023.10.1105/share/vscode/extensions/eamodio.gitlens/dist/glicons.woff2 from vscode-file: protocol (original URL: vscode-file://vscode-app/ni
x/store/kd22v8wj9fv6f33zv2vg3rww8swbgmdv-vscode-extension-eamodio-gitlens-2023.10.1105/share/vscode/extensions/eamodio.gitlens/dist/glicons.woff
2)
```

What I noticed, however, is that the `github.copilot` extension has the same problem:

| Figure 1 |
|---|
| ![image](https://github.com/NixOS/nixpkgs/assets/6796009/84d409ef-1b69-4f30-a572-13053d93a3fa) |
| Missing GitHub-Copilot Icon|

Furthermore, if I go into my `/nix/store/XXXXX-vscode-extensions/share/vscode/extensions/` folder and issues the command `rg "\"icons\": \{" --max-columns=100 --max-columns-preview=10 ./*`, I get the following output:

```
./vscjava.vscode-spring-boot-dashboard/package.json
30:    "icons": {

./github.copilot/package.json
304:		"icons": {

./eamodio.gitlens/package.json
7665:		"icons": {
```

Not sure about the spring-boot-dashboard extension, but it seems like extensions which define this attribute in their `package.json` cannot load their icons.
