From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.11 -> 2.0.12
Date: Wed, 01 Sep 2021 19:47:04 +0000
Message-ID: <136377.c910655518@nixpkgs.nixlore.dev>
In-Reply-To: <136377@nixpkgs.nixlore.dev>
References: <136377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136377#issuecomment-910655518
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ugh similar problems to last time we bumped (#132700), on macos 10.15:

```
[ 91%] Linking C shared module mosquitto_dynamic_security.so
Undefined symbols for architecture x86_64:
  "_mosquitto_broker_publish", referenced from:
      _dynsec_control_callback in plugin.c.o
  "_mosquitto_callback_register", referenced from:
      _mosquitto_plugin_init in plugin.c.o
  "_mosquitto_callback_unregister", referenced from:
      _mosquitto_plugin_cleanup in plugin.c.o
  "_mosquitto_calloc", referenced from:
      _dynsec_auth__base64_decode in auth.c.o
      _dynsec_clients__config_load in clients.c.o
      _dynsec_clients__process_create in clients.c.o
      _dynsec_groups__config_load in groups.c.o
      _dynsec_groups__process_create in groups.c.o
      _mosquitto_plugin_init in plugin.c.o
      _dynsec_roles__config_load in roles.c.o
      ...
  "_mosquitto_client_id", referenced from:
      _dynsec_auth__basic_auth_callback in auth.c.o
      _dynsec_clients__process_create in clients.c.o
      _dynsec_clients__process_delete in clients.c.o
      _dynsec_clients__process_disable in clients.c.o
      _dynsec_clients__process_enable in clients.c.o
      _dynsec_clients__process_set_id in clients.c.o
      _dynsec_clients__process_set_password in clients.c.o
...
...
```
