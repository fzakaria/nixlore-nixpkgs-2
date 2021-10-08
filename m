From: "insipx" <insipx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pgadmin -> PostgreSQL administration GUI tool
Date: Fri, 08 Oct 2021 11:02:42 +0000
Message-ID: <131571.c938550974@nixpkgs.nixlore.dev>
In-Reply-To: <131571@nixpkgs.nixlore.dev>
References: <131571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/131571#issuecomment-938550974
X-GitHub-Login: insipx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fwiw using docker accomplishes the same thing, and it's actually quite convenient when paired with postgres. Here's the dockerfile i use for pgadmin on NixOS (also there's an issue for this already https://github.com/NixOS/nixpkgs/issues/33103):

```
version: '3'


# Dockerfile for development purposes

services:
  substrate-archive-pg:
    image: 'postgres:latest'
    ports:
      - 6432:5432 # localhost_port:container_port ; don't change container_port
    environment:
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: 123 # change me
      POSTGRES_DB: polkadot # default db name
    networks:
      default:
        ipv4_address: 172.10.10.3
    volumes:
      # this volume executes a script that creates databases 'kusama' and 'test' in addition to 'polkadot'
      - ./scripts/docker_postgres_init.sql:/docker-entrypoint-initdb.d/docker_postgres_init.sql
      - ./scripts/postgresql.conf:/etc/postgresql.conf
  pgadmin:
    image: dpage/pgadmin4
    environment:
      PGADMIN_DEFAULT_EMAIL: "pgadmin4@pgadmin.org"
      PGADMIN_DEFAULT_PASSWORD: "admin"
    networks:
        default:
          ipv4_address: 172.10.10.4
    ports:
      - 16543:80
    restart: unless-stopped
    depends_on:
      - substrate-archive-pg
    
networks:
  default:
    name: sa-network 
    ipam:
      config:
        - subnet: 172.10.10.0/24
```

I apologize if slightly off-topic, but that's the best workaround I've found so far
