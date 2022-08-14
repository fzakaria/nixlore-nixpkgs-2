From: "pinage404" <pinage404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to use `services.self-deploy` ?
Date: Sun, 14 Aug 2022 17:05:57 +0000
Message-ID: <186686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186686
X-GitHub-Login: pinage404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

### Describe the bug
`self-deploy` exits with this error `error: getting status of '/var/lib/nixos-self-deploy/system': No such file or directory`

### Steps To Reproduce
Steps to reproduce the behavior:
1. [add `services.self-deploy` to your `configuration.nix`](https://gitlab.com/pinage404/dotfiles/-/commit/72c84ab016a5ce087c720c7b78e42acd49521967)
    ```nix
    {
      services.self-deploy = {
        enable = true;
        startAt = "15:30";
        repository = "https://gitlab.com/pinage404/dotfiles.git";
        branch = "main";
        nixFile = "/nixos/machine/gigabyte_sabre_15/configuration.nix"; # maybe this is wrong, but i have no idea what to put in the `default.nix` file
      };
    }
    ```
2. apply configuration `sudo nixos-rebuild switch`
3. start manually the service `sudo systemctl start self-deploy.service`
4. watch the logs `journalctl --unit self-deploy.service`

### Expected behavior
`self-deploy` should work or give an example of what the `services.self-deploy.nixFile` should contain or give more help to solve the problem

### Additional context
Add any other context about the problem here.
```sh
journalctl --unit self-deploy.service
```
```console
août 14 18:46:02 pinage404-sabre15-nixos systemd[1]: Started self-deploy.service.
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce: Utilisation de 'master' comme nom de la branche initiale. Le nom de la branche
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce: par défaut peut changer. Pour configurer le nom de la branche initiale
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce: pour tous les nouveaux dépôts, et supprimer cet avertissement, lancez :
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce:
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce:         git config --global init.defaultBranch <nom>
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce:
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce: Les noms les plus utilisés à la place de 'master' sont 'main', 'trunk' et
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce: 'development'. La branche nouvellement créée peut être rénommée avec :
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce:
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: astuce:         git branch -m <nom>
août 14 18:46:02 pinage404-sabre15-nixos self-deploy-start[229094]: Dépôt Git vide initialisé dans /var/lib/nixos-self-deploy/repo/.git/
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229095]: Depuis https://gitlab.com/pinage404/dotfiles
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229095]:  * branch            main       -> FETCH_HEAD
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: Note : basculement sur 'FETCH_HEAD'.
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: Vous êtes dans l'état « HEAD détachée ». Vous pouvez visiter, faire des modifications
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: expérimentales et les valider. Il vous suffit de faire un autre basculement pour
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: abandonner les commits que vous faites dans cet état sans impacter les autres branches
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: Si vous voulez créer une nouvelle branche pour conserver les commits que vous créez,
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: il vous suffit d'utiliser l'option -c de la commande switch comme ceci :
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]:   git switch -c <nom-de-la-nouvelle-branche>
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: Ou annuler cette opération avec :
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]:   git switch -
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: Désactivez ce conseil en renseignant la variable de configuration advice.detachedHead à false
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229165]: HEAD est maintenant sur d925590 add tools to modify clipboard
août 14 18:46:03 pinage404-sabre15-nixos self-deploy-start[229178]: error: getting status of '/var/lib/nixos-self-deploy/system': No such file or directory
août 14 18:46:03 pinage404-sabre15-nixos systemd[1]: self-deploy.service: Main process exited, code=exited, status=1/FAILURE
août 14 18:46:03 pinage404-sabre15-nixos systemd[1]: self-deploy.service: Failed with result 'exit-code'.
août 14 18:46:03 pinage404-sabre15-nixos systemd[1]: self-deploy.service: Consumed 538ms CPU time, received 4.1M IP traffic, sent 10.9K IP traffic.
```
### Notify maintainers
Maybe @lambdadog

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.126, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.1`
 - channels(pinage404): `"home-manager-21.11, nixos-21.11.337975.eabc3821918"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186686
