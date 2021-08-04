From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.10 -> 2.0.11
Date: Wed, 04 Aug 2021 21:40:39 +0000
Message-ID: <132700.c892993331@nixpkgs.nixlore.dev>
In-Reply-To: <132700@nixpkgs.nixlore.dev>
References: <132700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132700#issuecomment-892993331
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fails to build on macos 10.15:
```
[ 91%] Linking C shared module mosquitto_dynamic_security.so
Undefined symbols for architecture x86_64:
  "_BIO_ctrl", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_f_base64", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_free_all", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_new", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_push", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_read", referenced from:
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_s_mem", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_set_flags", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_BIO_write", referenced from:
      _dynsec_auth__base64_encode in auth.c.o
      _dynsec_auth__base64_decode in auth.c.o
  "_EVP_get_digestbyname", referenced from:
      _dynsec_auth__pw_hash in auth.c.o
      _dynsec_auth__basic_auth_callback in auth.c.o
  "_PKCS5_PBKDF2_HMAC", referenced from:
      _dynsec_auth__pw_hash in auth.c.o
      _dynsec_auth__basic_auth_callback in auth.c.o
  "_RAND_bytes", referenced from:
      _dynsec_auth__pw_hash in auth.c.o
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

<snip>

ld: symbol(s) not found for architecture x86_64
```
I highly suspect this commit https://github.com/eclipse/mosquitto/commit/e21eaeca37196439b3e89bb8fd2eb1903ef94845
