From: "udif" <udif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode (installed from nixpkgs.vscode or nixpkgs.vscode-with-extensions) cannot access the extensions store
Date: Wed, 02 Jun 2021 07:40:58 +0000
Message-ID: <125222.c852816332@nixpkgs.nixlore.dev>
In-Reply-To: <125222@nixpkgs.nixlore.dev>
References: <125222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125222#issuecomment-852816332
X-GitHub-Login: udif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your suggestion!

I've installed `cacert` :
```
[udif@udif-rh7 ~]$ nix-env -qa --installed "*" | grep cacert
nss-cacert-3.63
```
Unfortunately, this doesn't seem to have any effect. Running `code --verbose` still yields the same error:
```
[2442:0602/101821.281355:INFO:CONSOLE(627)] "%cTRACE color: #888 RequestService#request https://marketplace.visualstudio.com/_apis/public/gallery/extensionquery", source: file:///nix/store/lxp9wx82zmdvmsrk204vv1jz329k4wni-vscode-1.56.2/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (627)
[2516:0602/101821.302839:ERROR:ssl_client_socket_impl.cc(924)] handshake failed; returned -1, SSL error code 1, net_error -202
[2442:0602/101821.304280:INFO:CONSOLE(2701)] "Error querying extensions gallery XHR failed", source: file:///nix/store/lxp9wx82zmdvmsrk204vv1jz329k4wni-vscode-1.56.2/lib/vscode/resources/app/out/vs/workbench/workbench.desktop.main.js (2701)
[main 2021-06-02T07:18:40.100Z] update#checkForUpdates, state =  idle
[main 2021-06-02T07:18:40.101Z] update#setState checking for updates
[main 2021-06-02T07:18:40.101Z] RequestService#request https://update.code.visualstudio.com/api/update/linux-x64/stable/054a9295330880ed74ceaedda236253b4f39a335
[main 2021-06-02T07:18:40.101Z] resolveShellEnv(): skipped (VSCODE_CLI is set)
[2516:0602/101840.255689:ERROR:ssl_client_socket_impl.cc(924)] handshake failed; returned -1, SSL error code 1, net_error -202
[main 2021-06-02T07:18:40.256Z] Error: net::ERR_CERT_AUTHORITY_INVALID
    at SimpleURLLoaderWrapper.<anonymous> (electron/js2c/browser_init.js:109:7029)
```
I even tried installing the `google-chrome` package assuming that if there are any missing certs it will complain as well, or bring in any missing pakcages.
Unfortunately, google-chrome works fine after installing it, but vscode still doesn't :-(

I then googleed for `ssl_client_socket_impl.cc(924)` from the error message and came up with [this](https://stackoverflow.com/questions/39457645/selenium-chromedriver-ssl-error-handshake-failed):
I noticed that the suggestion to use the `--ignore-certificate-errors` flag, and surprisingly, it worked!
I still don't know why there are certificate errors, but at least I now have a working system.
