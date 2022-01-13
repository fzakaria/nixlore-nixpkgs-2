From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.websocket-client: 1.2.2 -> 1.2.3
Date: Thu, 13 Jan 2022 00:45:04 +0000
Message-ID: <154720.r851144889@nixpkgs.nixlore.dev>
In-Reply-To: <154720@nixpkgs.nixlore.dev>
References: <154720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154720#pullrequestreview-851144889
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

* [x] Diff LGTM
* [x] I noticed there's extra indentation (extra single space) before ``];`` (from ``propagatedBuildInputs, line 21``). Would be nice if this could be removed.
* [x] Commits LGTM
* [x] Builds via ``nix-review`` on x86_64-linux:

```
6 packages marked as broken and skipped:
awsebcli mlflow-server python310Packages.mlflow python310Packages.rl-coach python39Packages.mlflow python39Packages.rl-coach

35 packages failed to build:
aws-sam-cli home-assistant python310Packages.aioambient python310Packages.django-rq python310Packages.dockerspawner python310Packages.elegy python310Packages.flask-socketio python310Packages.homematicip python310Packages.jupyter-server-mathjax python310Packages.jupyter_server python310Packages.jupyterlab python310Packages.jupyterlab-git python310Packages.jupyterlab_server python310Packages.jupytext python310Packages.nbclassic python310Packages.nbdime python310Packages.praw python310Packages.python-engineio python310Packages.python-socketio python310Packages.qiskit-ibmq-provider python310Packages.runway-python python310Packages.sentry-sdk python310Packages.sopel python310Packages.spacy python310Packages.spacy-transformers python310Packages.tago python310Packages.tensorboardx python310Packages.tern python310Packages.textacy python310Packages.wandb python39Packages.spacy python39Packages.spacy-transformers python39Packages.textacy sourcehut.metasrht toil

139 packages built:
alerta-server appdaemon arion checkov cura docker-compose errbot giara gns3-gui gns3-server jellyfin-mpv-shim kube-hunter ledger_agent moodle-dl mopidy-jellyfin moz-phab mpfshell ntfy onionshare onionshare-gui opsdroid parquet-tools plex-mpv-shim python310Packages.aria2p python310Packages.celery python310Packages.chalice python310Packages.devolo-home-control-api python310Packages.django-raster python310Packages.djmail python310Packages.docker python310Packages.docker-py python310Packages.flower python310Packages.gensim python310Packages.gradient python310Packages.ibm-watson python310Packages.jellyfin-apiclient-python python310Packages.jupyter-repo2docker python310Packages.kubernetes python310Packages.ledger_agent python310Packages.ledgerblue python310Packages.libsoundtouch python310Packages.moto python310Packages.openshift python310Packages.pathy python310Packages.plexapi python310Packages.pushbullet python310Packages.pyfireservicerota python310Packages.pyskyqremote python310Packages.python-mpv-jsonipc python310Packages.roonapi python310Packages.samsungctl python310Packages.samsungtvws python310Packages.sense-energy python310Packages.slack-sdk python310Packages.slackclient python310Packages.smart-open python310Packages.tuya-iot-py-sdk python310Packages.waterfurnace python310Packages.websocket-client python39Packages.aioambient python39Packages.aria2p python39Packages.celery python39Packages.chalice python39Packages.devolo-home-control-api python39Packages.django-raster python39Packages.django-rq python39Packages.djmail python39Packages.docker python39Packages.docker-py python39Packages.dockerspawner python39Packages.elegy python39Packages.flask-socketio python39Packages.flower python39Packages.gensim python39Packages.gradient python39Packages.homematicip python39Packages.ibm-watson python39Packages.jellyfin-apiclient-python python39Packages.jupyter-repo2docker python39Packages.jupyter-server-mathjax python39Packages.jupyter_server python39Packages.jupyterlab python39Packages.jupyterlab-git python39Packages.jupyterlab_server python39Packages.jupytext python39Packages.kubernetes python39Packages.ledgerblue python39Packages.libsoundtouch python39Packages.moto python39Packages.nbclassic python39Packages.nbdime python39Packages.openshift python39Packages.pathy python39Packages.plexapi python39Packages.praw python39Packages.pushbullet python39Packages.pyfireservicerota python39Packages.pyskyqremote python39Packages.python-engineio python39Packages.python-mpv-jsonipc python39Packages.python-socketio python39Packages.qiskit python39Packages.qiskit-ibmq-provider python39Packages.roonapi python39Packages.runway-python python39Packages.samsungctl python39Packages.samsungtvws python39Packages.sense-energy python39Packages.sentry-sdk python39Packages.slack-sdk python39Packages.slackclient python39Packages.smart-open python39Packages.sopel python39Packages.tago python39Packages.tensorboardx python39Packages.tern python39Packages.tuya-iot-py-sdk python39Packages.wandb python39Packages.waterfurnace python39Packages.websocket-client snakemake sourcehut.buildsrht sourcehut.coresrht sourcehut.dispatchsrht sourcehut.gitsrht sourcehut.hgsrht sourcehut.hubsrht sourcehut.listssrht sourcehut.mansrht sourcehut.pastesrht sourcehut.todosrht streamlink streamlink-twitch-gui-bin tribler tts ulauncher urlwatch weechatScripts.wee-slack zeronet
```

Obviously, a lot of build failures, but subjectively several of the issues:
* Generally, tests failing on python 3.10
* Different versions of pydantic, pyyaml than packages expected
* Missing/different features in python 3.10 vs python 3.9

Reviewed-by: drewrisinger <drewrisinger@users.noreply.github.com>
