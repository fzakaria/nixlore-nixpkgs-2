From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.socketio-client: init at 0.7.2
Date: Mon, 17 Jan 2022 08:34:08 +0000
Message-ID: <155269.c1014262650@nixpkgs.nixlore.dev>
In-Reply-To: <155269@nixpkgs.nixlore.dev>
References: <155269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155269#issuecomment-1014262650
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the review, you're right, I will perform the changes.

Le lun. 17 janv. 2022 à 09:33, Fabian Affolter ***@***.***> a
écrit :

> ***@***.**** commented on this pull request.
>
> Please add pythonImportsCheck.
> ------------------------------
>
> In pkgs/development/python-modules/socketio-client/default.nix
> <https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785732317>:
>
> > +, fetchFromGitHub }:
>
> +buildPythonPackage rec {
>
>
> ⬇️ Suggested change
>
> -, fetchFromGitHub }:
>
> -buildPythonPackage rec {
>
> +, fetchFromGitHub
>
> +}:
>
> +
>
> +buildPythonPackage rec {
>
>
> ------------------------------
>
> In pkgs/development/python-modules/socketio-client/default.nix
> <https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785732377>:
>
> > +  checkInputs = [
>
> +    coverage
>
> +    nose
>
> +  ];
>
>
> Can be removed as the tests are not executed.
> ⬇️ Suggested change
>
> -  checkInputs = [
>
> -    coverage
>
> -    nose
>
> -  ];
>
>
> ------------------------------
>
> In pkgs/development/python-modules/socketio-client/default.nix
> <https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785732441>:
>
> > +  ];
>
> +
>
> +  checkInputs = [
>
> +    coverage
>
> +    nose
>
> +  ];
>
> +
>
> +  # Perform networking tests.
>
> +  doCheck = false;
>
> +
>
> +  passthru.updateScript = ./update.sh;
>
> +
>
> +  meta = with lib; {
>
> +    description = "A socket.io client library for protocol 1.x";
>
> +    homepage = "https://github.com/invisibleroads/socketIO-client";
>
> +    license = licenses.gpl3;
>
>
> ⬇️ Suggested change
>
> -    license = licenses.gpl3;
>
> +    license = licenses.mit;
>
>
> see https://github.com/invisibleroads/socketIO-client/blob/master/LICENSE
> ------------------------------
>
> In pkgs/development/python-modules/socketio-client/default.nix
> <https://github.com/NixOS/nixpkgs/pull/155269#discussion_r785733560>:
>
> > +
>
> +  propagatedBuildInputs = [
>
> +    six
>
> +    websocket-client
>
> +    requests
>
> +  ];
>
> +
>
> +  checkInputs = [
>
> +    coverage
>
> +    nose
>
> +  ];
>
> +
>
> +  # Perform networking tests.
>
> +  doCheck = false;
>
> +
>
> +  passthru.updateScript = ./update.sh;
>
>
> Please remove this. Doesn't add value as the module is not updated on a
> regular base (last action in the repo was over 4 years ago) and Python
> modules are updated in bulk.
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/155269#pullrequestreview-854014083>,
> or unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AACMZRC52LSV2O6UEZADDPDUWPH3ZANCNFSM5MDI4OPQ>
> .
> Triage notifications on the go with GitHub Mobile for iOS
> <https://apps.apple.com/app/apple-store/id1477376905?ct=notification-email&mt=8&pt=524675>
> or Android
> <https://play.google.com/store/apps/details?id=com.github.android&referrer=utm_campaign%3Dnotification-email%26utm_medium%3Demail%26utm_source%3Dgithub>.
>
> You are receiving this because you authored the thread.Message ID:
> ***@***.***>
>
