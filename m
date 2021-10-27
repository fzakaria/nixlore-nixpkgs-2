From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: use libwebsockets 4.x
Date: Wed, 27 Oct 2021 20:23:12 +0000
Message-ID: <123917.c953280946@nixpkgs.nixlore.dev>
In-Reply-To: <123917@nixpkgs.nixlore.dev>
References: <123917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123917#issuecomment-953280946
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed and tested with the following:

# Server

```sh
mosquitto -c mosquitto.conf -v
```

## mosquitto.conf

```
log_type debug
listener 9001
protocol websockets

listener 1883
protocol mqtt

allow_anonymous true
```

# mqtt websockets client

```python

#!/usr/bin/env python3

import paho.mqtt.client as mqtt

# The callback for when the client receives a CONNACK response from the server.
def on_connect(client, userdata, flags, rc):
    print("Connected with result code "+str(rc))

    # Subscribing in on_connect() means that if we lose the connection and
    # reconnect then subscriptions will be renewed.
    client.subscribe("$SYS/#")
    client.publish("bla/bla", payload="information")

# The callback for when a PUBLISH message is received from the server.
def on_message(client, userdata, msg):
    print(msg.topic+" "+str(msg.payload))

client = mqtt.Client(transport='websockets')
client.on_connect = on_connect
client.on_message = on_message

client.connect("localhost", 9001, 60)

# Blocking call that processes network traffic, dispatches callbacks and
# handles reconnecting.
# Other loop*() functions are available that give a threaded interface and a
# manual interface.
client.loop_forever()
```

# Listener

```sh
mosquitto_sub -h localhost -t bla/bla
```

Seems to be working fine with that!
