From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gios: init at 1.0.1
Date: Fri, 28 May 2021 22:28:10 +0000
Message-ID: <123171.rc641841036@nixpkgs.nixlore.dev>
In-Reply-To: <123171.patch.717d8c11ab13@nixpkgs.nixlore.dev>
References: <123171@nixpkgs.nixlore.dev> <123171.patch.717d8c11ab13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123171#discussion_r641841036
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gios/default.nix b/pkgs/development/python-modules/gios/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +, pytestCheckHook
> +, pythonOlder
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "gios";
> +  version = "1.0.1";
> +  disabled = pythonOlder "3.7";

does this even work?
```

self = <homeassistant.components.gios.config_flow.GiosFlowHandler object at 0x7ffdc9f5c4f0>
user_input = {'name': 'Foo', 'station_id': 123}

    async def async_step_user(self, user_input=None):
        """Handle a flow initialized by the user."""
        errors = {}

        if user_input is not None:
            try:
                await self.async_set_unique_id(
                    user_input[CONF_STATION_ID], raise_on_progress=False
                )
                self._abort_if_unique_id_configured()

                websession = async_get_clientsession(self.hass)

                with timeout(30):
                    gios = Gios(user_input[CONF_STATION_ID], websession)
>                   await gios.update()
E                   AttributeError: 'Gios' object has no attribute 'update'
```
Got quite a few other errors
