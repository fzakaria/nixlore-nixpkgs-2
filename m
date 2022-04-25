From: "mschwaig" <mschwaig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [gitlab-runner] `services.gitlab-runner.services.<name>.registrationConfigFile` ends up in the nix store
Date: Mon, 25 Apr 2022 10:25:29 +0000
Message-ID: <111746.c1108384048@nixpkgs.nixlore.dev>
In-Reply-To: <111746@nixpkgs.nixlore.dev>
References: <111746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111746#issuecomment-1108384048
X-GitHub-Login: mschwaig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I appreciate that you did something about this problem.

I also get this warning for my config, which does something like this:
```
let
  registrationTokenFile = "/root/.gitlab/registration_token.txt";
  registrationConfigScript = pkgs.writeShellScript "gitlab-runner-registration" ''
    CI_SERVER_URL=${ciServerUrl}
    REGISTRATION_TOKEN=$(cat "${registrationTokenFile}")
  '';
in {
  services.gitlab-runner = {
    enable = true;
    services = {
      nix = {
        registrationConfigFile = registrationConfigScript;
        [...]
```
In that case the warning is a false positive, because the registration token itself does not actually end up in the store. I think to avoid this problem the secret by itself would have to be represented in its own field as part of the service configuration so that the warning can look at that field by itself. I'm not sure if what I am doing in my config is a good way to make that happen and it's not a universal solution. Usually I would prefer my configs to not run code.

Maybe this can be taken into account as part of some future work, for example if someone implements https://github.com/NixOS/nixpkgs/issues/158284 and changes registration anyways.

It would be great if there was a better solution for this general problem, because even if a user sees the warning and fixes the issue the registration token is already in the store at that point and getting it back out is a pain. Right now probably not even an error would prevent it from ending up in the store.
