From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make epmd optionnal with Pleroma service
Date: Thu, 02 Sep 2021 14:23:44 +0000
Message-ID: <136405.c911742048@nixpkgs.nixlore.dev>
In-Reply-To: <136405@nixpkgs.nixlore.dev>
References: <136405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136405#issuecomment-911742048
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for having taken a look into this!

What did you do to check if something was running ? Did you check with systemctl ? 
The reason I am asking is that epmd is not started as part of a service, but by the beam itself.
If you run something like `sudo lsof -i -P -n | grep LISTEN`, do you see something running on port 4369 ? (without activating epmd).

If you want to be sure, you can start pleroma on an instance. Then after, try to enable rabbitmq on that instance (it uses the epmd service). You should see that the epmd.socket service fails with address already bound or something like that.
(`config.services.rabbitmq.enable = true;` should be enough).

Just to be sure I looked into the start script of any elixir release, here is what I found
```
start () {
  export_release_sys_config
  REL_EXEC="$1"
  shift
  exec "$REL_VSN_DIR/$REL_EXEC" \
       --cookie "$RELEASE_COOKIE" \
       $(release_distribution "$RELEASE_NODE") \
       --erl "-mode $RELEASE_MODE" \
       --erl-config "$RELEASE_SYS_CONFIG" \
       --boot "$REL_VSN_DIR/$RELEASE_BOOT_SCRIPT" \
       --boot-var RELEASE_LIB "$RELEASE_ROOT/lib" \
       --vm-args "$RELEASE_VM_ARGS" "$@"
}

release_distribution () {
  case $RELEASE_DISTRIBUTION in
    none)
      ;;

    name | sname)
      echo "--$RELEASE_DISTRIBUTION $1"
      ;;

    *)
      echo "ERROR: Expected sname, name, or none in RELEASE_DISTRIBUTION, got: $RELEASE_DISTRIBUTION" >&2
      exit 1
      ;;
  esac
}
```

It looks like those switches (to start epmd) are provided automatically.
If you want to check for yourself, you can just cat the `bin/pleroma` of the package, the same code should be there.

let me know if anything.
